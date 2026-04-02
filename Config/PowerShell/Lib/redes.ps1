<# Modo Compatibilidad #>
$batContent = @'
@echo ################################################################
@echo # Abriendo ajustes de red.... SAMSUNG??
@echo ################################################################
adb devices
adb shell am start com.android.settings/com.android.wifi.WifiSettings
@pause
'@
$tmp = "$env:TEMP\ps_alias_redes.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
