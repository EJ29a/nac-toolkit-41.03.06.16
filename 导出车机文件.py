#!/usr/bin/env python3
"""从车机导出配方所需的全部原厂文件，打包供重新适配 41.03.06.16 使用。

用法：双击「一键导出车机文件.bat」，或命令行运行：
    python 导出车机文件.py [车机IP]
"""
from __future__ import annotations

import hashlib
import json
import shlex
import sys
import zipfile
from pathlib import Path

from core.ssh_client import SSHClient

FW = "41.03.06.16"
DEFAULT_HOST = "172.31.254.1"
COMPONENTS_DIR = Path(__file__).resolve().parent / "components"
OUT_DIR = Path(__file__).resolve().parent / "车机文件导出"


def log(msg: str) -> None:
    print(msg, flush=True)


def collect_paths() -> list[str]:
    """收集所有组件配方里、车机上应存在的原厂文件路径（before != absent）。"""
    paths: set[str] = set()
    for comp_dir in sorted(COMPONENTS_DIR.iterdir()):
        recipe = comp_dir / f"{FW}.json"
        if not recipe.is_file():
            continue
        rows = json.loads(recipe.read_text(encoding="utf-8"))
        for row in rows:
            if row.get("before") != "absent":
                paths.add(row["path"])
    return sorted(paths)


def main() -> int:
    host = sys.argv[1] if len(sys.argv) > 1 else DEFAULT_HOST
    log(f"=== NAC 车机文件导出工具 ({FW}) ===")
    log(f"车机 IP: {host}  用户: root  端口: 22  密码: 空(免密)")
    log("")

    paths = collect_paths()
    log(f"配方中需要导出的原厂文件共 {len(paths)} 个")
    if not paths:
        log("错误：没有找到配方文件，请确认本脚本放在源码根目录（与 components 同级）。")
        return 1

    OUT_DIR.mkdir(exist_ok=True)
    manifest: list[dict] = []
    failed: list[str] = []

    try:
        with SSHClient(host, user="root", port=22, password=None) as ssh:
            log(f"已连接车机 {host}")
            for i, rel in enumerate(paths, 1):
                dst = f"/{rel}"
                try:
                    res = ssh.run(f"cat {shlex.quote(dst)}", capture_binary=True)
                    data = res.stdout
                    if not data:
                        raise RuntimeError("文件为空或不存在")
                    digest = hashlib.sha256(data).hexdigest()
                    # 保存到本地，保持目录结构
                    local = OUT_DIR / rel
                    local.parent.mkdir(parents=True, exist_ok=True)
                    local.write_bytes(data)
                    manifest.append(
                        {"path": rel, "sha256": digest, "size": len(data)}
                    )
                    log(f"[{i}/{len(paths)}] OK  {rel}  ({len(data)} bytes, {digest[:12]}...)")
                except Exception as exc:  # noqa: BLE001
                    failed.append(rel)
                    log(f"[{i}/{len(paths)}] 失败 {rel}  -> {exc}")
    except Exception as exc:  # noqa: BLE001
        log(f"连接车机失败：{exc}")
        log("请检查：车机是否开机、电脑是否连上车机 WiFi、IP 是否正确（软件里显示的那个）。")
        return 2

    # 写清单
    (OUT_DIR / "manifest.json").write_text(
        json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    # 写失败列表
    if failed:
        (OUT_DIR / "failed.txt").write_text("\n".join(failed), encoding="utf-8")

    # 打包为 zip（聊天窗口只接受 zip 等常见格式）
    zip_path = OUT_DIR.parent / f"车机文件导出_{FW}.zip"
    with zipfile.ZipFile(zip_path, "w", zipfile.ZIP_DEFLATED) as zf:
        for f in OUT_DIR.rglob("*"):
            if f.is_file():
                zf.write(f, arcname=str(f.relative_to(OUT_DIR.parent)))

    log("")
    log(f"=== 完成：成功 {len(manifest)} / {len(paths)}，失败 {len(failed)} ===")
    log(f"打包文件：{zip_path}")
    log("请把这个 zip 文件发给我，我会据此重新生成 41.03.06.16 的配方。")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
