<# Modo Compatibilidad #>
$batContent = @'
flutter build apk --release
'@
$tmp = "$env:TEMP\ps_alias_frelease.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
