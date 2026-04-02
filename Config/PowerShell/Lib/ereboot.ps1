<# Modo Compatibilidad #>
$batContent = @'
@ECHO off
Title REBOOT To EDL
mode con: cols=64 lines=18
fastbot reboot-edl
CLS
ECHO.
ECHO.
ECHO.
ECHO   :::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
ECHO   ::                                                       ::
ECHO   ::     Your Device is Rebooted to EDL successfully!      ::
ECHO   ::                                                       ::
ECHO   :::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
ECHO.
ECHO.
ECHO.
PAUSE

'@
$tmp = "$env:TEMP\ps_alias_ereboot.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
