# =========================================================
# CONFIGURACION MAESTRA (OneDrive) - TOKEN SAVER v16 (Blindado)
# =========================================================

$Global:MyToolsRoot = Split-Path $MyInvocation.MyCommand.Path
$Global:MyToolsLib = Join-Path $Global:MyToolsRoot "Lib"

# --- 1. PROTECCION PARA IA Y CARGA VISUAL DINAMICA ---
if ($Host.Name -eq 'ConsoleHost') {
    if (Get-Module -ListAvailable -Name Terminal-Icons) { Import-Module Terminal-Icons -ErrorAction SilentlyContinue }
    if (Get-Module -ListAvailable -Name PSReadLine) {
        Import-Module PSReadLine -ErrorAction SilentlyContinue
        try {
            Set-PSReadLineOption -PredictionSource History
            Set-PSReadLineOption -PredictionViewStyle ListView
            Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete
        } catch {}
    }
    
    # Lector de Tema Dinámico
    $themeFile = Join-Path $Global:MyToolsRoot "tema_activo.txt"
    $activeTheme = if (Test-Path $themeFile) { Get-Content $themeFile } else { "starship" }

    if ($activeTheme -eq "omp" -and (Get-Command oh-my-posh -ErrorAction SilentlyContinue)) {
        oh-my-posh init pwsh --config "https://raw.githubusercontent.com/JanDeDobbeleer/oh-my-posh/main/themes/jandedobbeleer.omp.json" | Invoke-Expression
    } elseif ($activeTheme -eq "starship" -and (Get-Command starship -ErrorAction SilentlyContinue)) {
        Invoke-Expression (&starship init powershell)
    }

    if (Get-Command zoxide -ErrorAction SilentlyContinue) { zoxide init powershell | Out-String | Invoke-Expression }
    if (Get-Command fastfetch -ErrorAction SilentlyContinue) { fastfetch --logo-color-1 cyan --logo-color-2 white }
}

# --- 2. CARGADOR DE LIBRERIA ---
if (Test-Path $Global:MyToolsLib) {
    Get-ChildItem $Global:MyToolsLib -Filter *.ps1 | ForEach-Object {
        $cmdName = $_.BaseName
        $cmdPath = $_.FullName
        New-Item -Path "function:global:$cmdName" -Value ( [scriptblock]::Create(". '$cmdPath' @args") ) -Force | Out-Null
    }
}

# --- 3. FUNCIONES ESTRUCTURALES Y UTILIDADES ---

function global:ayuda {
    Write-Host "################################################################" -ForegroundColor Cyan
    Write-Host "# COMANDOS DISPONIBLES (Modular OneDrive)" -ForegroundColor Cyan
    Write-Host "################################################################"
    if (Test-Path $Global:MyToolsLib) {
        (Get-ChildItem $Global:MyToolsLib -Filter *.ps1).BaseName | Sort-Object | Out-String | Write-Host -ForegroundColor White
    }
    Write-Host "SISTEMA: install-pijadas, backup-terminal, restore-terminal, reload" -ForegroundColor Yellow
    Write-Host "RED/WEB: ports, myip, check-web, get-video" -ForegroundColor Yellow
    Write-Host "DEV: nex-dev, gpush" -ForegroundColor Yellow
}

function global:cls { Clear-Host; if (Get-Command fastfetch -ErrorAction SilentlyContinue) { fastfetch } }

function global:ports {
    Get-NetTCPConnection -State Listen | Select-Object LocalAddress, LocalPort, OwningProcess | Sort-Object LocalPort
}

function global:myip {
    $public = curl.exe -s https://api.ipify.org
    $private = (Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.InterfaceAlias -like "*Wi-Fi*" }).IPAddress
    Write-Host "🌍 Pública: $public" -ForegroundColor Cyan
    Write-Host "🏠 Privada: $private" -ForegroundColor Yellow
}

function global:check-web {
    param([string]$url = "https://theultimadehesa.es")
    try {
        $res = Invoke-WebRequest -Uri $url -Method Head -ErrorAction Stop
        Write-Host "Estado de $url : OK (200)" -ForegroundColor Green
    } catch {
        Write-Host "Estado de $url : ERROR ($($_.Exception.Response.StatusCode.value__))" -ForegroundColor Red
    }
}

function global:get-video {
    param([string]$url)
    yt-dlp -f "bestvideo[ext=mp4]+bestaudio[ext=m4a]/best[ext=mp4]/best" $url
}

function global:gpush {
    param([string]$msg = "Update $(Get-Date -Format 'yyyy-MM-dd HH:mm')")
    git add .
    git commit -m $msg
    git push
    Write-Host "🚀 Cambios subidos a la nube" -ForegroundColor Magenta
}

function global:nex-dev {
    param($path = "C:\Ruta\A\Tu\Nexgestion")
    if (Test-Path $path) {
        Set-Location $path
        if (Test-Path ".\venv\Scripts\Activate.ps1") {
            & ".\venv\Scripts\Activate.ps1"
            Write-Host "🐍 Entorno Nexgestion activo" -ForegroundColor Green
        }
        code .
    } else {
        Write-Host "❌ Ruta no encontrada: $path" -ForegroundColor Red
    }
}

# --- 4. INSTALADOR DE DEPENDENCIAS ---

function global:Install-Pijadas {
    param(
        [switch]$UpdateOnly,
        [switch]$NoConfig
    )
    
    Write-Host "🚀 Superpotenciando PowerShell Terminal..." -ForegroundColor Green
    
    if (-not (Get-Module -ListAvailable -Name Terminal-Icons)) {
        Write-Host "🎨 Instalando iconos de terminal..." -ForegroundColor Cyan
        Install-Module -Name Terminal-Icons -Repository PSGallery -Force -AllowClobber
    }

    $packages = @(
        "JanDeDobbeleer.OhMyPosh",
        "ajeetdsouza.zoxide",
        "junegunn.fzf",
        "gerardog.gsudo",
        "fastfetch",
        "BurntSushi.ripgrep.MSVC",
        "sharkdp.bat",
        "Pagyer.lsd",
        "Starship.Starship",
        "sharkdp.fd",
        "Microsoft.PowerToys",
        "Gerane.MesloLGM-NF",
        "dsat.yt-dlp",
        "ImageMagick.ImageMagick",
        "jesseduffield.lazygit"
    )
    
    if ($UpdateOnly) {
        winget upgrade --all --accept-package-agreements --accept-source-agreements
        Write-Host "✅ Actualización global completada!" -ForegroundColor Green
        return
    }
    
    foreach ($pkg in $packages) {
        $installed = winget list $pkg --exact | Select-String $pkg
        if ($installed) {
            Write-Host "⏭️  $pkg ya instalado" -ForegroundColor Yellow
        } else {
            Write-Host "📦 Instalando $pkg..." -ForegroundColor Cyan
            winget install $pkg -s winget --accept-package-agreements --accept-source-agreements --silent --force
        }
    }

    Write-Host "🤖 Instalando CLIs de Inteligencia Artificial..." -ForegroundColor Cyan
    if (Get-Command npm -ErrorAction SilentlyContinue) { npm install -g @anthropic-ai/claude-code }
    if (Get-Command pip -ErrorAction SilentlyContinue) { pip install -U gemini-chat-cli google-generativeai } 
    
    if (-not $NoConfig) {
        Write-Host "⚙️  Configurando inits base..." -ForegroundColor Magenta
        
        # SuperPijadas Init (Los temas se cargan dinámicamente)
        $profileContent = @"
Import-Module Terminal-Icons -ErrorAction SilentlyContinue

if (Get-Command zoxide -ErrorAction SilentlyContinue) { 
    `$zInit = zoxide init powershell | Out-String
    if (-not [string]::IsNullOrWhiteSpace(`$zInit)) { Invoke-Expression `$zInit }
}

# Aliases Dev
if (Get-Command lsd -ErrorAction SilentlyContinue) {
    Set-Alias ls lsd
    Set-Alias ll lsd
}

Set-Alias cat bat
Set-Alias grep rg
Set-Alias find fd

# Función reload (Corrige el error de espacios y rutas dinámicas)
function reload { . `"`$PROFILE`" }
"@
        
        $pDir = Split-Path -Path "$PROFILE"
        $superPijadasPath = Join-Path -Path $pDir -ChildPath "SuperPijadas.ps1"
        $profileContent | Out-File -FilePath $superPijadasPath -Encoding UTF8 -Force
        
        $currentProfile = Get-Content $PROFILE -ErrorAction SilentlyContinue
        
        # INYECCIÓN DINÁMICA CIEGA: Inmune a nulos y cruces de OneDrive
        if ($currentProfile -notmatch "SuperPijadas.ps1") {
            $loaderCode = @'
            
$pDir = Split-Path -Path "$PROFILE"
$spPath = Join-Path -Path $pDir -ChildPath 'SuperPijadas.ps1'
if (Test-Path -Path $spPath) { . $spPath }
'@
            Add-Content -Path $PROFILE -Value $loaderCode -Force
        }

        Write-Host "✅ Configuración lista. Gestiona el tema visual con el comando 'theme'." -ForegroundColor Green
    }
    
    fastfetch
}

# --- 5. BACKUP Y RESTAURACIÓN ---

function global:backup-terminal {
    $od = $env:OneDriveConsumer; if (!$od) { $od = $env:OneDrive }
    $dest = "$od\Config\TerminalBackups\$(Get-Date -Format 'yyyy-MM-dd_HH-mm')"
    New-Item -ItemType Directory -Path $dest -Force | Out-Null
    Copy-Item "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json" -Destination "$dest\settings.json" -Force
    Copy-Item (Get-PSReadlineOption).HistorySavePath -Destination "$dest\history.txt" -Force
    Copy-Item $PROFILE -Destination "$dest\profile.ps1" -Force
    Write-Host "Backup completado en $dest" -ForegroundColor Green
}

function global:restore-terminal {
    param([string]$BackupDate)

    $od = $env:OneDriveConsumer; if (!$od) { $od = $env:OneDrive }
    $backupRoot = "$od\Config\TerminalBackups"
    
    if (-not $BackupDate) {
        $latest = Get-ChildItem $backupRoot -Directory | Sort-Object CreationTime -Descending | Select-Object -First 1
        if (!$latest) { Write-Host "❌ No hay backups en $backupRoot" -ForegroundColor Red; return }
        $source = $latest.FullName
        Write-Host "🔄 Usando el backup más reciente: $($latest.Name)" -ForegroundColor Cyan
    } else {
        $source = Join-Path $backupRoot $BackupDate
        if (-not (Test-Path $source)) { Write-Host "❌ No se encuentra la carpeta: $source" -ForegroundColor Red; return }
    }

    $wtPath = "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json"
    if (Test-Path "$source\settings.json") { 
        Copy-Item "$source\settings.json" -Destination $wtPath -Force
        Write-Host "✅ Settings de Terminal restaurados." -ForegroundColor Green
    }
    
    $historyPath = (Get-PSReadlineOption).HistorySavePath
    if (Test-Path "$source\history.txt") {
        $historyDir = Split-Path $historyPath
        if (!(Test-Path $historyDir)) { New-Item -ItemType Directory -Path $historyDir -Force }
        Copy-Item "$source\history.txt" -Destination $historyPath -Force
        Write-Host "✅ Historial restaurado." -ForegroundColor Green
    }

    if (Test-Path "$source\profile.ps1") { 
        Copy-Item "$source\profile.ps1" -Destination $PROFILE -Force
        Write-Host "✅ Perfil `$PROFILE restaurado." -ForegroundColor Green
    }

    Write-Host "🎉 Restauración completada. Cierra y abre la terminal." -ForegroundColor Magenta
}