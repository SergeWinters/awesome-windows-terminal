<# Modo Compatibilidad #>
$batContent = @'
@echo ################################################################
@echo # Conectando local??
@echo ################################################################
adb connect 127.0.0.1:58526
adb devices
@pause
'@
$tmp = "$env:TEMP\ps_alias_android.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
