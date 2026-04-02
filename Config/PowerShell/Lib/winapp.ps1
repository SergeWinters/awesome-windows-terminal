<# Modo Compatibilidad #>
$batContent = @'
for %f in (F:\Android\Apps\AppsOK\*.apk) do adb install -r "%f"
'@
$tmp = "$env:TEMP\ps_alias_winapp.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
