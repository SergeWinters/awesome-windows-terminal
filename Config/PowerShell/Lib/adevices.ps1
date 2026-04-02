<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
adb devices
'@
$tmp = "$env:TEMP\ps_alias_adevices.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
