# 🔧 COMANDOS PARA WINDOWS POWERSHELL
# Ejecuta estos comandos uno por uno en PowerShell

# 1. Verificar que estás en la carpeta correcta
Get-Location
# Deberías ver: C:\Users\FGC\plataforma-inspecciones

# 2. Crear estructura de carpetas principales
New-Item -ItemType Directory -Path "client" -Force
New-Item -ItemType Directory -Path "server" -Force  
New-Item -ItemType Directory -Path "scripts" -Force
New-Item -ItemType Directory -Path "docs" -Force

# 3. Crear subcarpetas del frontend (client)
New-Item -ItemType Directory -Path "client\src" -Force
New-Item -ItemType Directory -Path "client\src\components" -Force
New-Item -ItemType Directory -Path "client\src\pages" -Force
New-Item -ItemType Directory -Path "client\public" -Force

# 4. Crear subcarpetas del backend (server)
New-Item -ItemType Directory -Path "server\src" -Force
New-Item -ItemType Directory -Path "server\src\routes" -Force
New-Item -ItemType Directory -Path "server\src\models" -Force
New-Item -ItemType Directory -Path "server\src\controllers" -Force
New-Item -ItemType Directory -Path "server\src\config" -Force

# 5. Crear archivos básicos
New-Item -ItemType File -Path "README.md" -Force
New-Item -ItemType File -Path ".gitignore" -Force
New-Item -ItemType File -Path ".env.example" -Force
New-Item -ItemType File -Path "package.json" -Force
New-Item -ItemType File -Path "client\package.json" -Force
New-Item -ItemType File -Path "server\package.json" -Force

# 6. Verificar que todo se creó correctamente
Write-Host "=== ESTRUCTURA CREADA ===" -ForegroundColor Green
Get-ChildItem -Recurse | Select-Object FullName

Write-Host "`n✅ ¡Estructura creada exitosamente!" -ForegroundColor Green
Write-Host "📁 Ahora tienes:" -ForegroundColor Cyan
Write-Host "   - client/ (frontend)" -ForegroundColor White
Write-Host "   - server/ (backend)" -ForegroundColor White  
Write-Host "   - scripts/ (aquí irá el script de verificación)" -ForegroundColor White
Write-Host "   - docs/ (documentación)" -ForegroundColor White