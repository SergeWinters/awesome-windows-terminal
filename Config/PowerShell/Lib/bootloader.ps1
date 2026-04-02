<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
adb reboot bootloader
echo Bootloading...
'@
$tmp = "$env:TEMP\ps_alias_bootloader.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
