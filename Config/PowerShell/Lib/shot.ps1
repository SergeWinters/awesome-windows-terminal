<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
adb exec-out screencap -p > sc.png
'@
$tmp = "$env:TEMP\ps_alias_shot.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
