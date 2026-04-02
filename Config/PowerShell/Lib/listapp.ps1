<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
set /P text=Package?:
adb shell pm list packages -e | grep '%text%'
echo Done
'@
$tmp = "$env:TEMP\ps_alias_listapp.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
