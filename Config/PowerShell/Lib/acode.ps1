<# Modo Compatibilidad #>
$batContent = @'
antigravity .
'@
$tmp = "$env:TEMP\ps_alias_acode.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
