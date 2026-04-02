<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
adb shell su
adb shell setprop sys.usb.config diag,adb
'@
$tmp = "$env:TEMP\ps_alias_diagon.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
