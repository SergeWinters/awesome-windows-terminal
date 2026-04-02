# install.ps1
Write-Host "Iniciando configuración de MyCustomTools..." -ForegroundColor Cyan

# 1. Habilitar la ejecución de scripts para el usuario actual
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser -Force

# 2. Detectar la ruta dinámica donde el usuario ha clonado/descargado el repo
$installPath = $PSScriptRoot
$mainScript = Join-Path $installPath "MyCustomTools.ps1"

if (-not (Test-Path $mainScript)) {
    Write-Host "❌ Error: No se encuentra MyCustomTools.ps1 en $installPath" -ForegroundColor Red
    Write-Host "Asegúrate de ejecutar install.ps1 desde la raíz del repositorio." -ForegroundColor Yellow
    exit
}

# 3. Crear el directorio del perfil si no existe en la máquina nueva
$pDir = Split-Path $PROFILE
if (-not (Test-Path $pDir)) { New-Item -ItemType Directory -Path $pDir -Force | Out-Null }

# 4. Inyectar la carga dinámica en el perfil
$loadCommand = ". `"$mainScript`""
$profileContent = Get-Content $PROFILE -ErrorAction SilentlyContinue

if ($profileContent -match [regex]::Escape($mainScript)) {
    Write-Host "⏭️  El perfil ya estaba configurado previamente para esta ruta." -ForegroundColor Yellow
} else {
    Add-Content -Path $PROFILE -Value "`n# Carga dinámica de MyCustomTools`n$loadCommand" -Force
    Write-Host "✅ ¡Perfil Dinámico Universal Activado!" -ForegroundColor Green
}

Write-Host "🎉 Instalación completada. Cierra y abre la terminal, y ejecuta 'Install-Pijadas' para instalar las dependencias." -ForegroundColor Magenta