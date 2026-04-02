<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
set /P text=Package?:
set /P lvl=Level(0)?:
adb shell pm disable-user --user %lvl% %text%
echo Done
'@
$tmp = "$env:TEMP\ps_alias_disable.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
