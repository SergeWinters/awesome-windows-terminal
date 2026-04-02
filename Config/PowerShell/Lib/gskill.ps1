<# Modo Compatibilidad #>
$batContent = @'
uipro init --ai gemini
gemini
'@
$tmp = "$env:TEMP\ps_alias_gskill.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
