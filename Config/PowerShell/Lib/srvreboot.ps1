<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
set /p REMOTE_IP="Introduce la IP del servidor: "
set /p REMOTE_PW="Introduce la contraseña: "
if "%REMOTE_IP%"=="" (echo IP requerida & pause & exit /b)
if "%REMOTE_PW%"=="" (echo Password requerido & pause & exit /b)
C:\DATOS\Portables\PuTTYPortable\App\putty\PLINK.EXE -ssh root@%REMOTE_IP% -pw %REMOTE_PW% "echo 1 > /proc/sys/kernel/sysrq && echo b > /proc/sysrq-trigger"
'@
$tmp = "$env:TEMP\ps_alias_srvreboot.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
