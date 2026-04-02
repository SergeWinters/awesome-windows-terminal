<# Modo Compatibilidad #>
$batContent = @'
@echo ################################################################
@echo # Desactivando Xiaomi Account 
@echo ################################################################
adb shell pm disable-user --user 0 com.xiaomi.account
adb shell pm disable-user --user 0 com.xiaomi.finddevice
adb shell pm disable-user --user 1 com.xiaomi.account
adb shell pm disable-user --user 1 com.xiaomi.finddevice
adb shell pm disable-user --user 2 com.xiaomi.account
adb shell pm disable-user --user 2 com.xiaomi.finddevice
adb shell pm disable-user --user 3 com.xiaomi.account
adb shell pm disable-user --user 3 com.xiaomi.finddevicev
@pause
'@
$tmp = "$env:TEMP\ps_alias_disable-xiaomi-account.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
