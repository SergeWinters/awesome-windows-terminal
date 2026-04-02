<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
fastboot oem unlock
pause
'@
$tmp = "$env:TEMP\ps_alias_funlock.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
