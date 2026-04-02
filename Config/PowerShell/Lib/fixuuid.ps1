<# Modo Compatibilidad #>
$batContent = @'
@echo off
adb shell sqlite3 /data/data/com.android.providers.settings/databases/settings.db "update secure set value = '%1' where name = 'android_id'"
'@
$tmp = "$env:TEMP\ps_alias_fixuuid.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
