<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
cls
echo #################################
fastboot getvar all
echo #################################
set /P text=Any special var??
fastboot getvar %text%
echo Done
'@
$tmp = "$env:TEMP\ps_alias_getvar.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
