<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
cls
adb devices
adb reboot bootloader
fastboot devices
fastboot oem fb_mode_set
fastboot -w
fastboot oem fb_mode_clear
fastboot reboot
pause
echo OK?
'@
$tmp = "$env:TEMP\ps_alias_commserver.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
