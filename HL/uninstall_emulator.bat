@echo off
echo =====================================================
echo   Hardlock Emulator Uninstall / Restore Original
echo =====================================================
echo.

:: Check admin
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: This script must be run as Administrator!
    pause
    exit /b 1
)

echo Stopping hardlock service...
net stop hardlock >nul 2>&1

if exist "%SystemRoot%\system32\drivers\hardlock_original.bak" (
    echo Restoring original driver from backup...
    del /Q "%SystemRoot%\system32\drivers\hardlock.sys" >nul 2>&1
    copy /Y "%SystemRoot%\system32\drivers\hardlock_original.bak" "%SystemRoot%\system32\drivers\hardlock.sys" >nul
    echo OK - Original driver restored.
) else (
    echo Restoring original driver from HL_emul\hardlock_goc.sys...
    del /Q "%SystemRoot%\system32\drivers\hardlock.sys" >nul 2>&1
    copy /Y "%~dp0HL_emul\hardlock_goc.sys" "%SystemRoot%\system32\drivers\hardlock.sys" >nul
    echo OK - Original (GOC) driver restored.
)

echo Removing emulator registry dump...
reg delete "HKLM\System\CurrentControlSet\Services\Emulator" /f >nul 2>&1

echo Starting hardlock service...
net start hardlock

echo.
echo Done. Original dongle driver restored.
echo You will need the physical dongle again.
pause
