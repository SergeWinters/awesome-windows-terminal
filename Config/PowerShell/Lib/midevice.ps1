<# Modo Compatibilidad #>
$batContent = @'
@echo ################################################################
@echo # DESACTIVANDO MI FIND DEVICE
@echo ################################################################
adb shell pm disable-user --user 0 com.xiaomi.account
adb shell pm disable-user --user 0 com.xiaomi.finddevice
adb shell pm disable-user --user 0 com.xiaomi.mi_connect_service
adb shell pm disable-user --user 0 com.xiaomi.micloud.sdk
adb shell pm disable-user --user 0 com.xiaomi.miplay_client
'@
$tmp = "$env:TEMP\ps_alias_midevice.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
