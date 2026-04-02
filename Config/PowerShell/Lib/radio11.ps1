<# Modo Compatibilidad #>
$batContent = @'
@echo ################################################################
@echo # Abriendo ajustes de red.... SAMSUNG??
@echo ################################################################
adb devices
adb shell am start com.android.phone/.settings.RadioInfo
@pause
'@
$tmp = "$env:TEMP\ps_alias_radio11.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
