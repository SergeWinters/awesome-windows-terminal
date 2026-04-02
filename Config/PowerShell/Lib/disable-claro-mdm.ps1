<# Modo Compatibilidad #>
$batContent = @'
@echo ################################################################
@echo # Desactivando Pixel Control Phone 
@echo ################################################################
adb shell pm disable-user --user 0 co.sitic.pp
adb shell pm uninstall -k --user 0 co.sitic.pp
adb shell pm uninstall -k --user 0 com.motorola.paks
adb shell pm uninstall -k --user 0 com.motorola.paks.notification
adb shell pm disable-user --user 0 com.motorola.paks
adb shell pm disable-user --user 0 com.motorola.paks.notification
@pause
'@
$tmp = "$env:TEMP\ps_alias_disable-claro-mdm.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
