<# Modo Compatibilidad #>
$batContent = @'
adb shell twrp wipe data
adb shell twrp wipe cache
adb shell twrp wipe dalvik
pause
echo ALL OK, REBOOT?
reboot
echo All DONE!! :)
echo DroidT EOF
pause
'@
$tmp = "$env:TEMP\ps_alias_twrpclear.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
