<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
adb tcpip 5555
echo Escuchando en 5555
pause
'@
$tmp = "$env:TEMP\ps_alias_listen.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
