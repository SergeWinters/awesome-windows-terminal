<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
adb reboot
echo Going rebooting...
'@
$tmp = "$env:TEMP\ps_alias_areboot.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
