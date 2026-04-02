<# Modo Compatibilidad #>
$batContent = @'
@echo ################################################################
@echo # Chequeando bromcmddisable
@echo ################################################################
adb shell getprop ro.boot.bromcmddisable
@pause
'@
$tmp = "$env:TEMP\ps_alias_sec.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
