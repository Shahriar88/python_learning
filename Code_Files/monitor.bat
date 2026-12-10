@echo off
set "IP_ADDRESS=192.168.100.200"

title Ping Monitor %IP_ADDRESS%

:loop
cls
echo [%date% %time%]
echo Pinging %IP_ADDRESS% ...
echo.

ping -n 1 %IP_ADDRESS% >nul

if %errorlevel%==0 (
    echo ==========================================
    echo SUCCESS: %IP_ADDRESS% is reachable
    echo Time: %date% %time%
    echo ==========================================
    echo.
    pause
    cmd /k
)

echo Failed.
echo Waiting 60 seconds before retry...
echo.

for /L %%i in (1,1,60) do (
    cls
    echo [%date% %time%]
    echo Pinging %IP_ADDRESS% ...
    echo.
    echo Failed.
    echo Waiting... %%i sec
    timeout /t 1 /nobreak >nul
)

goto loop