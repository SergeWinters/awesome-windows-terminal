<# Modo Compatibilidad #>
$batContent = @'
.venv\Scripts\deactivate.bat
'@
$tmp = "$env:TEMP\ps_alias_disvenv.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
