# Archivo: Lib\theme.ps1
$themeFile = Join-Path $Global:MyToolsRoot "tema_activo.txt"
$current = if (Test-Path $themeFile) { Get-Content $themeFile } else { "starship" }

if ($current -eq "starship") {
    Set-Content -Path $themeFile -Value "omp"
    Write-Host "🎨 Tema cambiado a Oh-My-Posh (Diseño completo)." -ForegroundColor Cyan
} else {
    Set-Content -Path $themeFile -Value "starship"
    Write-Host "🚀 Tema cambiado a Starship (Diseño minimalista)." -ForegroundColor Yellow
}

# Recargar perfil automáticamente para aplicar el cambio
. $PROFILE