<# Modo Compatibilidad #>
$batContent = @'
tar -H ustar -c %1 > %1.tar

md5sum -t %1 >> %1.tar

mv %1.tar %1.tar.md5
'@
$tmp = "$env:TEMP\ps_alias_md5.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
