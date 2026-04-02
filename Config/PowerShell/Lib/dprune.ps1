<# Modo Compatibilidad #>
$batContent = @'
@echo off
docker system prune -f
'@
$tmp = "$env:TEMP\ps_alias_dprune.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
