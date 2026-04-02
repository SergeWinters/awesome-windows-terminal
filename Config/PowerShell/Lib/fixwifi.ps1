<# Modo Compatibilidad #>
$batContent = @'
@echo off
adb root
adb shell mount -o rw,remount,rw /system
adb push sqlite3 /system/sbin
adb shell chmod +x /system/sbin/sqlite3
adb shell sqlite3 /data/data/com.android.providers.settings/databases/settings.db "UPDATE global set value = 'us' WHERE name = 'wifi_country_code';"
'@
$tmp = "$env:TEMP\ps_alias_fixwifi.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
