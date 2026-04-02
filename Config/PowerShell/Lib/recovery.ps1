<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
adb reboot recovery
echo Going recovery...
'@
$tmp = "$env:TEMP\ps_alias_recovery.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
