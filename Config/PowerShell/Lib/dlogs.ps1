<# Modo Compatibilidad #>
$batContent = @'
@echo off
docker-compose logs -f
'@
$tmp = "$env:TEMP\ps_alias_dlogs.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
