<# Modo Compatibilidad #>
$batContent = @'
@echo off
docker-compose build
'@
$tmp = "$env:TEMP\ps_alias_dbuild.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
