# NAC 41.03.06.16 Toolkit（CarPlay / CarLife 增强 · 4 模块版）

面向 **国行 NAC Wave 4 `41.03.06.16`** 的一体化桌面工具，跨 Windows / macOS，基于 `PySide6` + SSH 部署。
本仓库由 v1.6 精简而来，只保留 4 个已验证的互联模块：**CarPlay 全屏（03）、无线 CarPlay（02）、百度 CarLife 全屏（04）、CarPlay 仪表投屏（06）**。

> 本工具箱仅供个人学习、研究与**自有车辆**调整使用，详见文末免责声明。

---

## 🙏 参考项目 & 特别感谢

本工具箱站在巨人的肩膀上，向以下开源项目致敬：

| 项目 | 作者 | 本工具箱借鉴之处 |
| :--- | :--- | :--- |
| [nac-toolkit（原版）](https://github.com/clark-lei/nac-toolkit) | [@clark-lei](https://github.com/clark-lei) | **NAC 一键刷机工具原作者**；原版工具的架构、界面与 SSH 部署流程基础 |
| [nac_unchained](https://github.com/Omelnyk55/nac_unchained) | [@Omelnyk55](https://github.com/Omelnyk55) | NAC 功能模块的移植参考（全屏、无线、仪表投屏等） |
| [arduino-psa-nac_rcc_cirocco](https://github.com/ludwig-v/arduino-psa-nac_rcc_cirocco) | [@ludwig-v](https://github.com/ludwig-v) | NAC 修改与配置思路，开启车机 WiFi 的方法 |
| [open-my-nac](https://github.com/ludwig-v/open-my-nac) | [@ludwig-v](https://github.com/ludwig-v) | 解锁固件，一键开启车机 SSH |

同时特别感谢**原版 NAC 一键刷机工具作者 [@clark-lei](https://github.com/clark-lei)** 打下的架构与流程基础，以及国内各位大神在拆解、逆向、调试过程中给予的无私帮助与指点，很多关键的坑都是靠大佬们的经验填平的。

> **关于二进制 helper**：`components/*/helpers/` 下的 `nacu06-cpdec`、`libnacu06cpalt.so`、`nacu06-clustermap` 等二进制来自上述上游项目及社区逆向成果，本仓库仅做打包与适配，未声明对其拥有版权；如权利人有异议请联系删除。本仓库代码部分按根目录 `LICENSE`（GPLv2）分发。

---

## 📸 界面预览

<img src="assets/screenshot_main.png" width="920" alt="NAC 工具箱主界面">

---

## 📦 包含的 4 个模块

| 模块 | 代号 | 功能 |
| --- | --- | --- |
| `fullscreen` | `03` | CarPlay `1920x720` 全屏 + 隐藏原厂侧栏/触摸穿透（Qt 共享内存监听） |
| `wireless` | `02` | 无线 CarPlay v2：蓝牙配对 + 车机热点自动建会话；`AAC-LC/AAC-ELD` 音频协商修复接电话/Siri 断连 |
| `carlife` | `04` | 百度 CarLife 默认 `1920x720` 全屏（联动 03 隐藏侧栏）；支持 `fullscreen-v4` 实验模式与 `1280x720` 原比例（`hd`）切换 |
| `cluster` | `06` | CarPlay 导航投屏到液晶仪表；支持 CIROCCO / Visteon 预设、`pw/ph` 清晰度调参（另附一键脚本） |

**注意：** 本仓库**不包含** 05 触控加速、07 系统精简、主题扩展、ESP32 刷写、倒车影像等模块，请勿从旧版工具包混用配置。

---

## 🚀 快速开始（源码运行）

1. 安装 Python 3.12（Windows 安装时勾选 **Add Python to PATH**）。
2. 解压本仓库后双击 `一键启动.bat`（首次会自动安装依赖）；macOS 可执行 `pip3 install -r requirements-gui.txt && python3 gui_main.py`。
3. 电脑连接与车机相同的 WiFi（通常是车机热点）。
4. 打开软件，按下面教程操作。

### 图形界面使用教程

**第零步：连接车机**
1. 点「扫描局域网车机」，选中发现的设备；或直接填车机 IP（常见 `192.168.43.1` / `172.31.254.1`，以实际为准）。
2. 点「连接并检查全部状态」，确认固件版本识别为 `41.03.06.16`，且各模块 `mismatch = 0`。

**第一步：先测后装（推荐）**
1. 勾选要体验的模块（`03` / `02` / `04` / `06`）。
2. 点「批量内存测试」——RAM 挂载方式，**不落盘，车机重启即还原**，零风险试功能。
3. 满意再进下一步；不满意点「批量卸载测试」一键还原。

**第二步：持久化安装**
1. 点「批量安装（PC + /opt 双备份）」，工具自动完成：备份 → 安装 → 重启车机。
2. 重启后重新「连接并检查全部状态」，确认功能生效。

**第三步：翻车急救**
- 「从车机 /opt 备份还原」：使用车机本地备份，速度最快。
- 「从电脑备份目录还原...」：手动选择电脑上的备份目录还原。

### 命令行对照表

| GUI 操作 | 等价命令 |
| --- | --- |
| 扫描局域网车机 | `python main.py --scan` |
| 连接并检查状态 | `python main.py --check <IP>` |
| 批量内存测试 | `python main.py --test <IP>` |
| 卸载测试还原 | `python main.py --untest <IP>` |
| 批量持久安装 | `python main.py --install <IP>` |
| 从电脑备份还原 | `python main.py --restore <备份目录> <IP>` |
| 从车机备份还原 | `python main.py --restore-device <IP>` |
| 离线配方校验 | `python main.py --validate-payload` |

> 只装单个模块可加 `--component fullscreen|wireless|carlife|cluster`；其他参数见 `python main.py --help`。

---

## ⚠️ 使用前须知

- **固件范围**：仅面向 NAC CN Wave 4 `41.03.06.16`（含 `_NAC-r0` 后缀）。工具配方里也保留了 `41.02.65.42` / `41.03.05.22`，但本仓库只在 `41.03.06.16` 上做过实车验证。
- **先跑「连接并检查全部状态」**：确认目标文件 `mismatch = 0` 且 guard 校验通过再安装；若显示 `哈希异常` 请**不要安装**，先反馈检查。
- **先试后装**：优先用「批量内存测试」确认效果，再执行持久化安装。
- **双重备份**：持久安装前工具会自动做「电脑备份 + 车机 `/opt` 备份」两份。
- **过程勿断电断网**：安装/还原进行中保持车机供电与 WiFi 稳定；安装完成后车机会自动重启，属于正常现象。
- **无线 CarPlay 车机热点**：热点必须在原厂菜单里**手动开启一次**（并保持开启）；工具只做检测与连接，不会替你打开热点。热点未开时手机可能弹出“使用 CarPlay”但没有后续。
- **CarLife 全屏**：`04` 模块只负责车机端全屏/隐藏侧栏；**君用盒子后台仍需先把输出分辨率改成 `1920x720`**。
- **SSH 安全**：解锁后车机 SSH 以 root 可登录，操作完成后请尽快关闭/恢复，不要让车机长期暴露在热点网络里。
- **仪表投屏清晰度**：iPhone 的清晰度/字号由 `pw/ph`（告诉 iPhone 的屏幕物理毫米数）控制，可用 [`extras/一键调节投屏清晰度.bat`](extras/一键调节投屏清晰度.bat) 一键切换。

---

## 📁 仓库结构

```
nac-toolkit-41.03.06.16/
├── 一键启动.bat                  # Windows 启动 GUI（首次自动装依赖）
├── 一键导出车机文件.bat / 导出车机文件.py
├── gui_main.py / main.py         # GUI 与 CLI 入口
├── core/                         # 扫描、SSH、安装/备份/还原引擎
├── components/                   # 4 个模块的配方 JSON、deploy.sh 与 helper
│   ├── true_fullscreen/          # 03 CarPlay 全屏
│   ├── wireless_carplay/         # 02 无线 CarPlay
│   ├── carlife_fullscreen/       # 04 CarLife 全屏
│   └── cluster_map/              # 06 仪表投屏
├── gui/                          # PySide6 界面
├── assets/                       # 图标与界面截图
├── extras/                       # 附加脚本（投屏清晰度 pw/ph 一键切换）
└── LICENSE                       # GPLv2
```

---

## 免责声明

1. 本工具仅供个人学习、研究以及对**自有车辆**进行个性化调整使用，请勿用于商业用途或任何违法违规场景。
2. 修改车机系统存在变砖、功能异常、**失去原厂质保**等风险，请在充分了解后果后谨慎操作。
3. 使用本工具产生的一切直接或间接后果（包括但不限于车辆故障、数据丢失、质保失效、行车安全问题）均由使用者自行承担，作者概不负责。
4. 本项目与 Stellantis、Peugeot、Citroën 及任何官方厂商无关；文中提及的品牌与商标归各自权利人所有。
5. 一旦继续使用本工具，即视为您已完整阅读、理解并接受以上全部条款。
