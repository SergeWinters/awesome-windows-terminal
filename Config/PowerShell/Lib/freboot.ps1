<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
fastboot reboot
echo Going rebooting...
'@
$tmp = "$env:TEMP\ps_alias_freboot.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
