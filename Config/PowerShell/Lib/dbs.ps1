<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
cls
set /p BASE_PATH="Introduce la ruta de origen (default F:\Apps\Apps con Sdcard): "
if "%BASE_PATH%"=="" set "BASE_PATH=F:\Apps\Apps con Sdcard"

echo 00%%  ..........................................?
cd /d "%BASE_PATH%"
cls
echo 40%%  ..........................................?
if exist "DroidT" (
    adb push DroidT /sdcard/
)
cls
echo 60%%  ..........................................?
if exist "Maps.Me.Android" (
    cd "Maps.Me.Android"
    adb push Android /sdcard/
    cd ..
)
cls
echo 70%%  ..........................................?
if exist "MapsWithMe" (
    adb push MapsWithMe /sdcard/
)
cls
echo 90%%  ..........................................?
if exist "Sygic Maps" (
    cd "Sygic Maps"
    adb push Android /sdcard/
    cd ..
)
cls
echo 100%%  ..........................................?
echo All DONE!! :)
echo DroidT EOF
pause
'@
$tmp = "$env:TEMP\ps_alias_dbs.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
