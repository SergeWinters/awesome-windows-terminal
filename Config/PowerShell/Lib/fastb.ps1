<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
adb reboot fastboot
echo Going fastboot...
'@
$tmp = "$env:TEMP\ps_alias_fastb.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
