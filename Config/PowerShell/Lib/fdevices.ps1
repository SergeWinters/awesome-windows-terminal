<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
fastboot devices
'@
$tmp = "$env:TEMP\ps_alias_fdevices.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
