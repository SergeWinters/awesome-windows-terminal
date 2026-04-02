<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
set /p app=Entra el Package (applist):
adb shell monkey -p %app% -c android.intent.category.LAUNCHER 1
'@
$tmp = "$env:TEMP\ps_alias_run.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
