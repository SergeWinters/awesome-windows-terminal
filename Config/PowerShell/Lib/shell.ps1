<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
adb shell
'@
$tmp = "$env:TEMP\ps_alias_shell.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
