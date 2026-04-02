<# Modo Compatibilidad #>
$batContent = @'
@echo ################################################################
@echo # Desactivando Pixel Control Phone 
@echo ################################################################
adb shell pm disable-user --user 0 com.google.android.apps.work.oobconfig
adb shell pm uninstall -k --user 0 com.google.android.apps.work.oobconfig
@pause
'@
$tmp = "$env:TEMP\ps_alias_disable-pixel-mdm.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
