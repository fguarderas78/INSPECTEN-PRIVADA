@echo off
title 🏠 Plataforma de Inspecciones
color 0a
cls
echo ================================
echo 🏠 PLATAFORMA DE INSPECCIONES
echo ================================
echo.
echo 🚀 Iniciando servidores...
echo.
start "Backend" cmd /k "cd /d \"%~dp0server\" && npm run dev"
echo ⏳ Esperando 3 segundos...
timeout /t 3 /nobreak >nul
start "Frontend" cmd /k "cd /d \"%~dp0client\" && npm start"
echo.
echo ✅ Servidores iniciados!
echo.
echo 🌐 URLs:
echo    Frontend: http://localhost:3000
echo    Backend:  http://localhost:5000
echo.
echo 🔑 Credenciales:
echo    Email: admin@inspecciones.com
echo    Password: admin123
echo.
echo 💡 NOTA: Se abrirán 2 ventanas (backend y frontend)
echo    NO las cierres para que funcione correctamente
echo.
pause
