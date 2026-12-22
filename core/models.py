"""Data models, component registry, resource resolution, and observer interface."""

from __future__ import annotations

import sys
import time
from dataclasses import dataclass, field
from pathlib import Path
from typing import Callable, Protocol

from components.carlife_fullscreen import profile as carlife_profile
from components.cluster_map import profile as cluster_profile
from components.recipe import Target
from components.true_fullscreen import profile as fullscreen_profile
from components.wireless_carplay import profile as wireless_profile

VERSION = "1.0.0"
DEVICE_BACKUPS_ROOT = "/opt/nac-cn-wave4-backups"
REMOTE_STAGE = "/tmp/nac-cn-wave4-stage"
BACKUP_FILES = (
    "profile.tsv",
    "before.tsv",
    "before-link",
    "before-dir",
    "backup.tar",
    "device-host-key",
    "device-hardware-id",
    "component",
)


class InstallerError(RuntimeError):
    """Operational error raised by scanner, SSH, engine, or install modules."""


class CancelledError(InstallerError):
    """Raised when the user cancels a running scan, SSH operation, or task."""


def resource_root() -> Path:
    """Locate bundled project root cleanly in source, onefile (--onefile), or onedir mode."""
    meipass = getattr(sys, "_MEIPASS", None)
    if meipass:
        return Path(meipass).resolve()
    if getattr(sys, "frozen", False):
        return Path(sys.executable).resolve().parent
    return Path(__file__).resolve().parent.parent


def app_data_root() -> Path:
    """Writable directory next to the executable (or repo root in source mode) for local backups."""
    if getattr(sys, "frozen", False):
        exe_parent = Path(sys.executable).resolve().parent
        # macOS .app bundle: store backups next to the .app rather than inside Contents/MacOS
        if sys.platform == "darwin" and exe_parent.name == "MacOS" and exe_parent.parent.name == "Contents":
            return exe_parent.parent.parent.parent
        return exe_parent
    return Path(__file__).resolve().parent.parent


@dataclass(frozen=True)
class ComponentSpec:
    """Descriptor for an installable NAC CN Wave 4 feature component."""

    key: str
    title: str
    description: str
    subpath: str
    service: str | None
    health_checks: tuple[tuple[str, str], ...]
    load_targets: Callable[[str], list[Target]]

    @property
    def directory(self) -> Path:
        return resource_root() / "components" / self.subpath

    @property
    def deploy_script(self) -> Path:
        return self.directory / "deploy.sh"


COMPONENTS: dict[str, ComponentSpec] = {
    "fullscreen": ComponentSpec(
        key="fullscreen",
        title="全屏 CarPlay (03)",
        description="1920x720 铺满全屏，Qt 共享内存监听隐藏原厂侧栏并与倒车界面联动。",
        subpath="true_fullscreen",
        service=fullscreen_profile.SERVICE,
        health_checks=(
            ("CHECK_DIPO", "active"),
            ("CHECK_CARPLAY", "active"),
            ("CHECK_HMI", "active"),
            ("CHECK_DRIVE", "active"),
        ),
        load_targets=fullscreen_profile.load_targets,
    ),
    "wireless": ComponentSpec(
        key="wireless",
        title="无线 CarPlay (02)-AAC 修复版-先测后装",
        description="Wi-Fi + 蓝牙自动触发无线 CarPlay；v2 库启用 AAC-LC/AAC-ELD 音频协商（修复接电话/Siri 断连与无线杂音，CARPLAY_AAC 可调）。",
        subpath="wireless_carplay",
        service=wireless_profile.SERVICE,
        health_checks=(("CHECK_DIPO", "active"), ("CHECK_MMS", "active")),
        load_targets=wireless_profile.load_targets,
    ),
    "carlife": ComponentSpec(
        key="carlife",
        title="百度 CarLife (04)-可以尝试-可能出现字体发虚",
        description="默认 1920x720 全屏（联动 03 隐藏侧栏），支持一键切回 1280x720 原比例高清。",
        subpath="carlife_fullscreen",
        service=carlife_profile.SERVICE,
        health_checks=(("CHECK_CARLIFE", "active"), ("CHECK_HMI", "active")),
        load_targets=carlife_profile.load_targets,
    ),
    "cluster": ComponentSpec(
        key="cluster",
        title="CarPlay 仪表台导航投屏 (06)",
        description="将 CarPlay 地图投屏到液晶仪表，支持 CIROCCO / Visteon 仪表预设、原厂导航恢复与 LD_PRELOAD 合并（建议先测试再安装）。",
        subpath="cluster_map",
        service=cluster_profile.SERVICE,
        health_checks=(
            ("CHECK_CPDEC", "active"),
            ("CHECK_DIPO", "active"),
            ("CHECK_CARPLAY", "active"),
        ),
        load_targets=cluster_profile.load_targets,
    ),
}
COMPONENT_CHOICES = (*COMPONENTS.keys(), "all")


def resolve_components(choice: str) -> list[ComponentSpec]:
    """Resolve 'all', a single component key, or comma-separated keys in canonical order."""
    if choice == "all":
        return list(COMPONENTS.values())
    parts = [p.strip() for p in choice.split(",") if p.strip()]
    if not parts:
        raise InstallerError(f"Unsupported component: {choice}")
    seen: list[ComponentSpec] = []
    for part in parts:
        if part == "all":
            return list(COMPONENTS.values())
        if part not in COMPONENTS:
            raise InstallerError(f"Unsupported component: {part}")
        spec = COMPONENTS[part]
        if spec not in seen:
            seen.append(spec)
    return seen


@dataclass(frozen=True)
class ComponentStatus:
    """Snapshot returned by check for one component."""

    key: str
    firmware: str
    total: int
    installed: int
    pending: int
    mismatch: int
    bind_mounts: int
    service_enabled: str
    service_active: str
    root_mount: str
    mmc_mount: str
    device_backup: bool
    display: str = ""
    hardware_id: str = ""
    raw: dict[str, str] = field(default_factory=dict)

    @property
    def state_label(self) -> str:
        if self.bind_mounts > 0:
            return "RAM测试中"
        if self.mismatch > 0:
            return "哈希异常"
        if self.total > 0 and self.installed == self.total and self.pending == 0:
            return "已安装"
        if self.installed > 0 and self.pending > 0:
            return "部分安装"
        return "未安装"


@dataclass(frozen=True)
class NacCandidate:
    """Discovered head unit / SSH candidate from LAN + ARP scan."""

    ip: str
    mac: str
    vendor: str
    ssh_open: bool
    banner: str = ""
    version_id: str = ""
    supported_firmware: str = ""
    fb_mode: str = ""


@dataclass(frozen=True)
class SerialPortCandidate:
    """Kept for backward compatibility; unused after ESP32 support removal."""

    device: str
    description: str
    vid_pid: str
    reason: str
    score: int


class ProgressObserver(Protocol):
    """Callback sink used by CLI and GUI workers."""

    def log(self, message: str, level: str = "info") -> None:
        ...

    def progress(self, percent: int, status: str = "") -> None:
        ...

    def component_status(self, status: ComponentStatus) -> None:
        ...


class ConsoleObserver:
    """Default terminal observer compatible with existing CLI output."""

    def log(self, message: str, level: str = "info") -> None:
        stamp = time.strftime("%H:%M:%S")
        stream = sys.stderr if level == "error" else sys.stdout
        print(f"{stamp}  {message}", file=stream, flush=True)

    def progress(self, percent: int, status: str = "") -> None:
        return

    def component_status(self, status: ComponentStatus) -> None:
        return

    def is_cancelled(self) -> bool:
        return False

    def check_cancelled(self) -> None:
        if self.is_cancelled():
            raise CancelledError("操作已被用户取消")

    def register_cancel_hook(self, fn: Callable[[], None]) -> None:
        return


def observer_is_cancelled(observer: object | None) -> bool:
    fn = getattr(observer, "is_cancelled", None)
    return bool(fn()) if callable(fn) else False


def observer_check_cancelled(observer: object | None) -> None:
    if observer_is_cancelled(observer):
        raise CancelledError("操作已被用户取消")


def observer_register_cancel_hook(observer: object | None, fn: Callable[[], None]) -> None:
    reg = getattr(observer, "register_cancel_hook", None)
    if callable(reg):
        reg(fn)
