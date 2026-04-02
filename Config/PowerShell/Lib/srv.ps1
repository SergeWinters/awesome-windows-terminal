<# Modo Compatibilidad #>
$batContent = @'
@echo off
setlocal
set /p SRV_IP="Introduce la IP del servidor (SSH root): "
if "%SRV_IP%"=="" (
    echo Error: IP no proporcionada.
    pause
    exit /b
)
ssh root@%SRV_IP%
'@
$tmp = "$env:TEMP\ps_alias_srv.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
