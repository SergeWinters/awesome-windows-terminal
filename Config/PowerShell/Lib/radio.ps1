<# Modo Compatibilidad #>
$batContent = @'
@echo ################################################################
@echo # Abriendo ajustes de red.... SAMSUNG??
@echo ################################################################
adb devices
adb shell am start com.android.settings/.RadioInfo
@pause
'@
$tmp = "$env:TEMP\ps_alias_radio.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
