<# Modo Compatibilidad #>
$batContent = @'
@echo off
docker-compose up -d
'@
$tmp = "$env:TEMP\ps_alias_dup.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
