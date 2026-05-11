@echo off
echo =====================================================
echo   Hardlock Dongle Emulator Installation
echo   MODAD: 030C  /  Dongle ID: 095B945D
echo =====================================================
echo.

:: Check admin
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: This script must be run as Administrator!
    echo Right-click and select "Run as administrator"
    pause
    exit /b 1
)

echo [Step 1/3] Importing dongle dump into registry...
echo   Path: HKLM\System\CurrentControlSet\Services\Emulator\Dumps\HardLock\030C
regedit /s "%~dp0HL-Dump\030C_emul.REG"
if %errorlevel% neq 0 (
    echo ERROR: Failed to import registry file!
    pause
    exit /b 1
)
echo   OK - Registry dump imported.
echo.

echo [Step 2/3] Replacing hardlock.sys with emulator driver...

:: Stop the service first
echo   Stopping hardlock service...
net stop hardlock >nul 2>&1

:: Backup original driver
if exist "%SystemRoot%\system32\drivers\hardlock.sys" (
    echo   Backing up original driver to hardlock_original.bak...
    copy /Y "%SystemRoot%\system32\drivers\hardlock.sys" "%SystemRoot%\system32\drivers\hardlock_original.bak" >nul
)

:: Copy emulator driver
echo   Installing emulator driver (24KB)...
copy /Y "%~dp0HL_emul\hardlock.sys" "%SystemRoot%\system32\drivers\hardlock.sys" >nul
if %errorlevel% neq 0 (
    echo ERROR: Failed to copy emulator driver!
    pause
    exit /b 1
)

:: Start the service
echo   Starting hardlock service...
net start hardlock
if %errorlevel% neq 0 (
    echo WARNING: Service did not start. You may need to reboot.
)
echo   OK - Emulator driver installed.
echo.

echo [Step 3/3] Verifying installation...
echo   Checking registry...
reg query "HKLM\System\CurrentControlSet\Services\Emulator\Dumps\HardLock\030C" /v ID >nul 2>&1
if %errorlevel% equ 0 (
    echo   OK - Dump found in registry (ID: 095B945D)
) else (
    echo   WARNING - Dump not found in registry!
)

echo   Checking driver...
for %%A in ("%SystemRoot%\system32\drivers\hardlock.sys") do (
    if %%~zA LSS 50000 (
        echo   OK - Emulator driver installed (%%~zA bytes)
    ) else (
        echo   WARNING - Driver size is %%~zA bytes (expected ~24064 for emulator)
    )
)
echo.

echo =====================================================
echo   Installation complete!
echo   You can now launch OFFPIPE 3 without the dongle.
echo.
echo   To restore the original driver, run:
echo     uninstall_emulator.bat
echo =====================================================
pause
