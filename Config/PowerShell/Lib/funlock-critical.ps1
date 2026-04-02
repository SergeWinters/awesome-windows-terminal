<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
fastboot flashing unlock_critical
pause
'@
$tmp = "$env:TEMP\ps_alias_funlock-critical.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
