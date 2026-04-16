@echo off
echo ATTiny85 Ethical Reverse Shell Listener - Lab Only
echo Usage: Edit IP/port in HIDBeacon.ino
echo.
set /p PORT=Enter port (default 4444): 
if "%PORT%"=="" set PORT=4444
echo Listening on port %PORT%...
ncat -lvnp %PORT%
pause
