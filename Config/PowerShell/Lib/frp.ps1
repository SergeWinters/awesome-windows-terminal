<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
cls
adb devices
adb shell content insert --uri content://settings/secure --bind name:s:user_setup_complete --bind value:s:1
pause
echo OK?
'@
$tmp = "$env:TEMP\ps_alias_frp.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
