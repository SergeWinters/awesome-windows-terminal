<# Modo Compatibilidad #>
$batContent = @'
python -m venv .venv
.venv\Scripts\activate
'@
$tmp = "$env:TEMP\ps_alias_venv.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
