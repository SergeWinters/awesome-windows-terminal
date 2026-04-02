<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
adb shell pm list packages
'@
$tmp = "$env:TEMP\ps_alias_applist.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
