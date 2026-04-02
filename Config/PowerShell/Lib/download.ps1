<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
adb reboot download
echo Downloading...
'@
$tmp = "$env:TEMP\ps_alias_download.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
