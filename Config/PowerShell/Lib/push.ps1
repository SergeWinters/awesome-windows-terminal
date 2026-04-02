<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
adb push %1
pause
'@
$tmp = "$env:TEMP\ps_alias_push.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
