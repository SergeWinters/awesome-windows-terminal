<# Modo Compatibilidad #>
$batContent = @'
@echo off
docker ps
'@
$tmp = "$env:TEMP\ps_alias_dlist.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
