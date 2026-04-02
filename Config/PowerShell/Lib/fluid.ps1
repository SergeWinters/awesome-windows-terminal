<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
cls
adb devices
cls
adb shell wm overscan 0,0,0,0
adb shell pm grant com.fb.fluid android.permission.WRITE_SECURE_SETTINGS
echo ................................
echo All DONE!! :)
echo DroidT EOF
pause
'@
$tmp = "$env:TEMP\ps_alias_fluid.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
