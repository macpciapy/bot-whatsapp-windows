@echo off
chcp 65001 > nul 2>&1
setlocal enabledelayedexpansion
cls
echo.
echo ╒════════════════════════════════════════════════════════════╦
echo ║          BOT WHATSAPP - IAXPY v1.0                         ║
echo ║          Instalador Automático                             ║
echo ╚════════════════════════════════════════════════════════════╣
echo.
echo [1/3] Verificando Node.js...
node --version > nul 2>&1
if errorlevel 1 (
    cls
    echo.
    echo ╒════════════════════════════════════════════════════════════╦
    echo ║  ERROR: Node.js no está instalado                          ║
    echo ╚════════════════════════════════════════════════════════════╣
    echo.
    echo Descarga desde: https://nodejs.org/en/download/
    echo Instala y ejecuta este archivo nuevamente.
    echo.
    pause
    exit /b 1
)
for /f "tokens=*" %%%%i in ('node --version') do set NODE_VERSION=%%%%i
echo      v NODE.js !NODE_VERSION! encontrado
echo.
echo [2/3] Generando archivos...
if not exist "node_modules" (
    node create-files.js
    if errorlevel 1 (
        echo ERROR: Fallo
        pause
        exit /b 1
    )
)
echo      v Archivos generados
echo.
echo [3/3] Instalando dependencias (2-3 minutos)...
call npm install --silent
if errorlevel 1 (
    echo ERROR: npm install fallo
    pause
    exit /b 1
)
echo      v Instalacion completada
echo.
cls
echo.
echo ╒════════════════════════════════════════════════════════════╦
echo ║  CHECK LISTO PARA USAR                                        ║
echo ╚════════════════════════════════════════════════════════════╣
echo.
echo El bot se iniciara en 3 segundos...
echo.
echo WEB Abre en tu navegador: http://localhost:3000
echo PHONE Escanea el codigo QR en WhatsApp
echo.
echo Presiona Ctrl+C para detener
echo.
timeout /t 3 /nobreak
cls
npm start
pause
