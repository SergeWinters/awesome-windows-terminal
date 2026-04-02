<# Modo Compatibilidad #>
$batContent = @'
@echo ################################################################
@echo # Desactivando Samsung Update 
@echo ################################################################
adb shell pm disable-user --user 0 com.sec.android.soagent
adb shell pm disable-user --user 0 com.wssyncmldm

@pause
'@
$tmp = "$env:TEMP\ps_alias_disable-sam-update.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
