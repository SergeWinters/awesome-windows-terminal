<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
set /P text=Package?:
adb shell pm path %text%
echo Done
'@
$tmp = "$env:TEMP\ps_alias_apppath.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
