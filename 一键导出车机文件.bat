@echo off
chcp 65001 >nul
cd /d "%~dp0"
title NAC 车机文件导出工具
echo.
echo  ============================================
echo   NAC 车机文件导出工具  (41.03.06.16)
echo  ============================================
echo.
echo  使用前提：
echo    1. 电脑已连上车机 WiFi（和软件里一样）
echo    2. 车机已开机、SSH 已解锁
echo    3. 已装好 Python 和依赖（一键启动脚本装过即可）
echo.
echo  默认车机 IP 为 172.31.254.1，如需修改，
echo  请用命令行运行：python 导出车机文件.py 你的车机IP
echo.
echo  --------------------------------------------
echo.

where python >nul 2>nul
if errorlevel 1 (
    echo  [错误] 未检测到 Python，请先安装 Python 3.12 并勾选 Add Python to PATH
    pause
    exit /b 1
)

python 导出车机文件.py

echo.
echo  导出结束后，把生成的「车机文件导出_41.03.06.16.zip」发给我。
echo.
pause
