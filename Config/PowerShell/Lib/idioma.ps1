<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
set /p APK_PATH="Ruta del APK (default C:\DATOS\Portables\Locale_&_Language_v4.1.0.apk): "
if "%APK_PATH%"=="" set APK_PATH="C:\DATOS\Portables\Locale_&_Language_v4.1.0.apk"
adb install -r %APK_PATH%
adb shell pm grant com.sightidea.locale android.permission.CHANGE_CONFIGURATION
adb shell monkey -p com.sightidea.locale -c android.intent.category.LAUNCHER 1
pause
'@
$tmp = "$env:TEMP\ps_alias_idioma.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
