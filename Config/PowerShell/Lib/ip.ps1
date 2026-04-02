<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
ipconfig | findstr /R /C:"Direcci.* IP"
'@
$tmp = "$env:TEMP\ps_alias_ip.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
