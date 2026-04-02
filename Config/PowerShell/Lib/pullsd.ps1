<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
adb pull /sdcard/ copysd
'@
$tmp = "$env:TEMP\ps_alias_pullsd.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
