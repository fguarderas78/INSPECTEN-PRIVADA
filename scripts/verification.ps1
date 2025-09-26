# Script de Verificacion para Windows PowerShell
Write-Host "VERIFICACION DE PLATAFORMA DE INSPECCIONES" -ForegroundColor Blue
Write-Host "=============================================" -ForegroundColor Blue

$errorCount = 0
$warningCount = 0
$successCount = 0

function Write-Success {
    param($message)
    Write-Host "   [OK] $message" -ForegroundColor Green
    $script:successCount++
}

function Write-Warning {
    param($message)
    Write-Host "   [WARN] $message" -ForegroundColor Yellow
    $script:warningCount++
}

function Write-Error-Custom {
    param($message)
    Write-Host "   [ERROR] $message" -ForegroundColor Red
    $script:errorCount++
}

function Write-Step {
    param($message)
    Write-Host "[STEP] $message" -ForegroundColor Cyan
}

# Verificar prerrequisitos
Write-Host ""
Write-Host "VERIFICANDO PRERREQUISITOS" -ForegroundColor Magenta
Write-Step "Verificando Node.js..."
try {
    $nodeVersion = node --version
    Write-Success "Node.js instalado: $nodeVersion"
} catch {
    Write-Error-Custom "Node.js no esta instalado"
}

Write-Step "Verificando NPM..."
try {
    $npmVersion = npm --version
    Write-Success "NPM instalado: $npmVersion"
} catch {
    Write-Error-Custom "NPM no esta instalado"
}

Write-Step "Verificando Git..."
try {
    $gitVersion = git --version
    Write-Success "Git instalado: $gitVersion"
} catch {
    Write-Warning "Git no esta instalado (recomendado)"
}

# Verificar estructura del proyecto
Write-Host ""
Write-Host "VERIFICANDO ESTRUCTURA DEL PROYECTO" -ForegroundColor Magenta

$directories = @("client", "server", "scripts", "docs", "client\src", "server\src")
foreach ($dir in $directories) {
    if (Test-Path $dir) {
        Write-Success "Directorio encontrado: $dir"
    } else {
        Write-Error-Custom "Directorio faltante: $dir"
    }
}

$files = @("README.md", ".gitignore", "package.json")
foreach ($file in $files) {
    if (Test-Path $file) {
        Write-Success "Archivo encontrado: $file"
    } else {
        Write-Warning "Archivo faltante: $file"
    }
}

# Verificar dependencias
Write-Host ""
Write-Host "VERIFICANDO DEPENDENCIAS" -ForegroundColor Magenta

if (Test-Path "client\node_modules") {
    Write-Success "node_modules del frontend existe"
} else {
    Write-Warning "node_modules del frontend no existe"
    Write-Host "        Para solucionarlo: cd client y luego npm install" -ForegroundColor Gray
}

if (Test-Path "server\node_modules") {
    Write-Success "node_modules del backend existe"
} else {
    Write-Warning "node_modules del backend no existe"
    Write-Host "        Para solucionarlo: cd server y luego npm install" -ForegroundColor Gray
}

# Verificar archivos de configuracion
Write-Host ""
Write-Host "VERIFICANDO CONFIGURACION" -ForegroundColor Magenta

if (Test-Path ".env") {
    Write-Success "Archivo .env encontrado"
} else {
    Write-Warning "Archivo .env no encontrado"
    Write-Host "        Para solucionarlo: copiar .env.example a .env" -ForegroundColor Gray
}

if (Test-Path "client\package.json") {
    Write-Success "package.json del frontend encontrado"
} else {
    Write-Error-Custom "package.json del frontend faltante"
}

if (Test-Path "server\package.json") {
    Write-Success "package.json del backend encontrado"
} else {
    Write-Error-Custom "package.json del backend faltante"
}

# Verificar puertos
Write-Host ""
Write-Host "VERIFICANDO PUERTOS" -ForegroundColor Magenta
$frontendPort = 3000
$backendPort = 5000

try {
    $frontendInUse = Get-NetTCPConnection -LocalPort $frontendPort -ErrorAction SilentlyContinue
    if ($frontendInUse) {
        Write-Warning "Puerto $frontendPort ya esta en uso"
    } else {
        Write-Success "Puerto $frontendPort disponible para frontend"
    }
} catch {
    Write-Success "Puerto $frontendPort disponible para frontend"
}

try {
    $backendInUse = Get-NetTCPConnection -LocalPort $backendPort -ErrorAction SilentlyContinue
    if ($backendInUse) {
        Write-Warning "Puerto $backendPort ya esta en uso"
    } else {
        Write-Success "Puerto $backendPort disponible para backend"
    }
} catch {
    Write-Success "Puerto $backendPort disponible para backend"
}

# Resumen final
Write-Host ""
Write-Host "RESUMEN FINAL" -ForegroundColor Blue
Write-Host "=============" -ForegroundColor Blue
Write-Host "[OK] Exitosas: $successCount" -ForegroundColor Green
Write-Host "[WARN] Advertencias: $warningCount" -ForegroundColor Yellow  
Write-Host "[ERROR] Errores: $errorCount" -ForegroundColor Red

Write-Host ""
if ($errorCount -eq 0) {
    Write-Host "EXCELENTE! Tu plataforma esta lista para desarrollo!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Proximos pasos:" -ForegroundColor Cyan
    Write-Host "  1. Instalar dependencias del frontend:" -ForegroundColor White
    Write-Host "     cd client" -ForegroundColor Gray
    Write-Host "     npm install" -ForegroundColor Gray
    Write-Host "  2. Instalar dependencias del backend:" -ForegroundColor White
    Write-Host "     cd server" -ForegroundColor Gray
    Write-Host "     npm install" -ForegroundColor Gray
    Write-Host "  3. Ejecutar en modo desarrollo:" -ForegroundColor White
    Write-Host "     npm run dev" -ForegroundColor Gray
} else {
    Write-Host "Se encontraron problemas que requieren atencion" -ForegroundColor Red
    Write-Host "Revisa los errores marcados con [ERROR] antes de continuar" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Verificacion completada!" -ForegroundColor Blue
Write-Host "========================" -ForegroundColor Blue