<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
adb pull %1
pause
'@
$tmp = "$env:TEMP\ps_alias_pull.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
