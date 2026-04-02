<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
adb shell su -c "am broadcast -a android.provider.Telephony.SECRET_CODE -d android_secret_code://IOTHIDDENMENU"
echo enable hidden...
'@
$tmp = "$env:TEMP\ps_alias_hiddenmenu.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
