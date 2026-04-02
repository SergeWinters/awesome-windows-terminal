<# Modo Compatibilidad #>
$batContent = @'
ag-kit init
antigravity .
'@
$tmp = "$env:TEMP\ps_alias_askill.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
