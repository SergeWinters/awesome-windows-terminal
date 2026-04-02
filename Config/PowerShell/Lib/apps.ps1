# Elevación de privilegios
if (!([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Start-Process powershell.exe "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    exit
}

# Configuración de rutas y arquitectura
$pathWinget = Join-Path $PSScriptRoot "winget_apps.txt"
$pathScoop  = Join-Path $PSScriptRoot "scoop_apps.txt"
$isArm      = $env:PROCESSOR_ARCHITECTURE -eq "ARM64"
$archFlag   = if ($isArm) { "--architecture arm64" } else { "" }

Clear-Host
Write-Host "--- GESTOR DE ENTORNO FORGENEX ---" -ForegroundColor Cyan
Write-Host "Sistema detectado: $(if ($isArm) { 'ARM64 (Surface)' } else { 'x86/x64 (Estándar)' })" -ForegroundColor Gray
Write-Host "1. Exportar apps actuales a archivos .txt"
Write-Host "2. Instalar apps desde archivos .txt"
Write-Host "3. Salir"
$choice = Read-Host "Selecciona una opción"

# --- OPCIÓN 1: EXPORTAR ---
if ($choice -eq "1") {
    Write-Host "Exportando Winget..." -ForegroundColor Yellow
    winget list --source winget | Out-String -Stream | Select-Object -Skip 3 | ForEach-Object { if ($_ -match '^\s*(\S+)') { $matches[1] } } | Out-File -FilePath $pathWinget -Encoding utf8
    
    Write-Host "Exportando Scoop..." -ForegroundColor Yellow
    scoop list | Out-String -Stream | Select-Object -Skip 4 | ForEach-Object { if ($_ -match '^\s*(\S+)') { $matches[1] } } | Out-File -FilePath $pathScoop -Encoding utf8
    
    Write-Host "Listas actualizadas en $PSScriptRoot" -ForegroundColor Green
}

# --- OPCIÓN 2: INSTALAR ---
elseif ($choice -eq "2") {
    # Instalación Winget
    if (Test-Path $pathWinget) {
        $apps = Get-Content $pathWinget | Where-Object { $_ -ne "" }
        foreach ($app in $apps) {
            Write-Host "Instalando (Winget): $app" -ForegroundColor Yellow
            # Se aplica $archFlag solo si es ARM64
            Invoke-Expression "winget install --id $app $archFlag --silent --accept-package-agreements --accept-source-agreements"
        }
    }

    # Instalación Scoop
    if (Test-Path $pathScoop) {
        if (!(Get-Command scoop -ErrorAction SilentlyContinue)) {
            Write-Host "Instalando Scoop..." -ForegroundColor Cyan
            Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
            Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression
        }
        $appsScoop = Get-Content $pathScoop | Where-Object { $_ -ne "" }
        foreach ($app in $appsScoop) {
            Write-Host "Instalando (Scoop): $app" -ForegroundColor Yellow
            scoop install $app
        }
    }
    Write-Host "¡Entorno listo para darle caña a theultimadehesa.es!" -ForegroundColor Green
}