@echo off
chcp 65001 >nul
cd /d "%~dp0"
title NAC-Toolkit 41.03.06.16
echo.
echo  ============================================
echo   NAC-Toolkit 41.03.06.16  一键启动脚本
echo  ============================================
echo.

where python >nul 2>nul
if errorlevel 1 (
    echo  [错误] 未检测到 Python
    echo.
    echo  请先安装 Python 3.12：
    echo    https://www.python.org/downloads/release/python-3120/
    echo.
    echo  安装时请务必勾选 "Add Python to PATH" ！
    echo.
    pause
    exit /b 1
)

echo  [1/3] 当前 Python 版本：
python --version
echo.

echo  [2/3] 正在安装依赖（首次运行需几分钟，请耐心等待）...
python -m pip install -r requirements-gui.txt
if errorlevel 1 (
    echo.
    echo  [错误] 依赖安装失败，请检查网络后重试
    pause
    exit /b 1
)
echo.

echo  [3/3] 正在启动图形界面...
echo.
python gui_main.py

echo.
echo  程序已退出。
pause
