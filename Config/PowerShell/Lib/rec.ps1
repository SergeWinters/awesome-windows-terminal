<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
adb shell screenrecord /sdcard/filename.mp4
adb pull /sdcard/filename.mp4
adb shell rm /sdcard/filename.mp4
'@
$tmp = "$env:TEMP\ps_alias_rec.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
