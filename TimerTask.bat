@echo off
setlocal

:: Ruta del ejecutable
set "EXE_NAME=SetTimerResolution.exe"
set "SOURCE=%~dp0%EXE_NAME%"
set "TARGET_DIR=%ProgramData%\TimerResolution"
set "STARTUP_FOLDER=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"
set "SHORTCUT_NAME=TimerResolution.lnk"
set "SHORTCUT_PATH=%STARTUP_FOLDER%\%SHORTCUT_NAME%"

:: Verifica que el ejecutable exista
if not exist "%SOURCE%" (
    echo ❌ No se encontró "%EXE_NAME%" en el mismo directorio que este .bat
    pause
    exit /b
)

:: Crea la carpeta de destino
mkdir "%TARGET_DIR%" >nul 2>&1

:: Copia el ejecutable
copy /Y "%SOURCE%" "%TARGET_DIR%\%EXE_NAME%" >nul

:: Crea acceso directo en carpeta de inicio
echo Set oWS = WScript.CreateObject("WScript.Shell") > "%temp%\CreateShortcut.vbs"
echo Set oLink = oWS.CreateShortcut("%SHORTCUT_PATH%") >> "%temp%\CreateShortcut.vbs"
echo oLink.TargetPath = "%TARGET_DIR%\%EXE_NAME%" >> "%temp%\CreateShortcut.vbs"
echo oLink.Arguments = "--resolution 5000 --no-console" >> "%temp%\CreateShortcut.vbs"
echo oLink.WindowStyle = 7 >> "%temp%\CreateShortcut.vbs"
echo oLink.Save >> "%temp%\CreateShortcut.vbs"

:: Ejecuta el script
cscript //nologo "%temp%\CreateShortcut.vbs"
del "%temp%\CreateShortcut.vbs"

echo ✅ TimerResolution configurado para iniciarse con Windows en modo oculto a 0.5ms
pause
