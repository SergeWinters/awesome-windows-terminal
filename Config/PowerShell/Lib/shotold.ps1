<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
adb shell screencap -p /sdcard/sc.png
adb pull /sdcard/sc.png
adb shell rm /sdcard/sc.png
'@
$tmp = "$env:TEMP\ps_alias_shotold.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
