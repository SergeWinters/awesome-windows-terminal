<# Modo Compatibilidad #>
$batContent = @'
@echo ################################################################
@echo # Desconectando??
@echo ################################################################
adb disconnect
adb devices
adb kill-server
@pause
'@
$tmp = "$env:TEMP\ps_alias_disconnect.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
