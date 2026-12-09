@echo off
chcp 65001 >nul
cd /d %~dp0
echo 正在启动 3D 机房，目录：%CD%
echo 请不要关这个窗口，浏览器会自动打开 http://127.0.0.1:8080/
echo 如果浏览器没自动打开，手动打开这个地址。
start http://127.0.0.1:8080/
py -m http.server --bind 127.0.0.1 8080
pause
