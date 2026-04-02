<# Modo Compatibilidad #>
$batContent = @'
@echo off
echo Secure ID:
adb shell sqlite3 /data/data/com.android.providers.settings/databases/settings.db "select value from secure where name = 'android_id'"
'@
$tmp = "$env:TEMP\ps_alias_getuuid.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
