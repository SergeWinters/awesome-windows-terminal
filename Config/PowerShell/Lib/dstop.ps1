<# Modo Compatibilidad #>
$batContent = @'
@echo off
docker-compose down
'@
$tmp = "$env:TEMP\ps_alias_dstop.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
