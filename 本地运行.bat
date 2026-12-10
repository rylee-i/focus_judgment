@echo off
chcp 65001 >nul
cd /d %~dp0
set "PY=D:\Psychopy\python.exe"
if not exist "%PY%" set "PY=python"
echo 正在启动本地服务：http://127.0.0.1:8783/index.html
echo 关闭本窗口即停止服务。
start "" "http://127.0.0.1:8783/index.html"
"%PY%" -m http.server 8783 --bind 127.0.0.1
pause
