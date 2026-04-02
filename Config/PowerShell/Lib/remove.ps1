<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
@ECHO OFF
set /P text=Package?:
adb uninstall '%text%'
echo Done
'@
$tmp = "$env:TEMP\ps_alias_remove.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
