<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
adb sideload %1
pause
'@
$tmp = "$env:TEMP\ps_alias_side.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
