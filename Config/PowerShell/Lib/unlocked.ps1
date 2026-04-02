<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
cls
echo #################################
fastboot getvar unlocked
echo Done
'@
$tmp = "$env:TEMP\ps_alias_unlocked.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
