@echo off
title ATTiny85 Rubber Ducky Host Server
cd /d "%~dp0"
echo Starting LAN HTTP Server + Shell Listener...
echo Edit IP in HIDBeacon.ino before flashing!
powershell -ExecutionPolicy Bypass -File "lan_server.ps1"
pause

 s