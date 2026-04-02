<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
cls
fastboot getvar product
echo #################################
fastboot getvar unlocked
echo #################################
'@
$tmp = "$env:TEMP\ps_alias_product.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
