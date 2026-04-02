<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
adb devices
echo MODEL:
adb shell getprop ro.boot.em.model
echo CSC:
adb shell ls /prism/etc/carriers/single
echo _____
echo KG:
adb shell getprop ro.boot.fnvn_lock
echo MTK:
adb shell getprop ro.vendor.mtk_lte_support
echo SEC:
adb shell getprop ro.boot.odin_download
echo KG:
adb shell getprop knox.kg.state
'@
$tmp = "$env:TEMP\ps_alias_info.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
