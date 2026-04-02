<# Modo Compatibilidad #>
$batContent = @'
@echo ################################################################
@echo # Activando web en 80
@echo ################################################################
ipconfig | findstr /R /C:"Direcci.* IP"
python -m http.server 80
@pause
'@
$tmp = "$env:TEMP\ps_alias_webon.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
