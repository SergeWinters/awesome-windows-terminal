<# Modo Compatibilidad #>
$batContent = @'
start .
'@
$tmp = "$env:TEMP\ps_alias_op.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
