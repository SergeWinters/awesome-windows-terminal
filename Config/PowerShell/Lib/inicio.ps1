<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
adb devices
adb shell input keyevent 3
'@
$tmp = "$env:TEMP\ps_alias_inicio.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
