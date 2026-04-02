<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
adb devices
adb shell input keyevent 4
'@
$tmp = "$env:TEMP\ps_alias_atras.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
