<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
adb shell pm disable-user --user 1 com.google.android.apps.work.oobconfig
adb shell pm disable-user --user 2 com.google.android.apps.work.oobconfig
adb shell pm disable-user --user 3 com.google.android.apps.work.oobconfig
echo Done
'@
$tmp = "$env:TEMP\ps_alias_pixel-off.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
