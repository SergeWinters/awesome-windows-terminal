<# Modo Compatibilidad #>
$batContent = @'
@ECHO OFF
SETLOCAL ENABLEEXTENSIONS

echo --- Configuración de Red Forgenex ---
set /p IPH="Introduce IP Casa (default 192.168.1.10): "
if "%IPH%"=="" set IPH=192.168.1.10
set /p HOSTH="Introduce Proxy Host Casa (default 10.7.15.3): "
if "%HOSTH%"=="" set HOSTH=10.7.15.3
set /p PORTH="Introduce Puerto Proxy Casa (default 1717): "
if "%PORTH%"=="" set PORTH=1717

set /p IPW="Introduce IP Trabajo (default 10.7.13.3): "
if "%IPW%"=="" set IPW=10.7.13.3
set /p HOSTW="Introduce Proxy Host Trabajo (default 10.7.15.3): "
if "%HOSTW%"=="" set HOSTW=10.7.15.3
set /p PORTW="Introduce Puerto Proxy Trabajo (default 1717): "
if "%PORTW%"=="" set PORTW=1717

SET COMMAND=%1
IF "%COMMAND%"=="" (
    set /p COMMAND="¿Aplicar configuración Trabajo (w) o Casa (h)?: "
)

IF /I "%COMMAND%"=="w" GOTO:W
IF /I "%COMMAND%"=="h" GOTO:H

:W
  echo Configurando entorno TRABAJO...
  netsh interface ipv4 set address name="Ethernet" static %IPW% 255.255.255.0 10.7.13.1
  netsh interface ipv4 set dns name="Ethernet" static 10.3.254.18
  netsh winhttp set proxy proxy-server="%HOSTW%:%PORTW%" bypass-list="<local>"
  reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Internet Settings" /v "ProxyServer" /f /d "%HOSTW%:%PORTW%"
  setx /M http_proxy "http://%HOSTW%:%PORTW%"
  setx /M https_proxy "http://%HOSTW%:%PORTW%"
  setx /M HTTP_PROXY "http://%HOSTW%:%PORTW%"
  setx /M HTTPS_PROXY "http://%HOSTW%:%PORTW%"
  call git config --global https.proxy "http://%HOSTW%:%PORTW%"
  call npm config set http "http://%HOSTW%:%PORTW%"
  call npm config set https-proxy "http://%HOSTW%:%PORTW%"
  call proxy-setup w
GOTO:EOF

:H
  echo Configurando entorno CASA...
  netsh interface ipv4 set address name="Ethernet" static %IPH% 255.255.255.0 192.168.1.1
  netsh winhttp set proxy proxy-server="%HOSTH%:%PORTH%" bypass-list="<local>"
  reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Internet Settings" /v "ProxyServer" /f /d "%HOSTH%:%PORTH%"
  setx /M http_proxy "http://%HOSTH%:%PORTH%"
  setx /M https_proxy "http://%HOSTH%:%PORTH%"
  setx /M HTTP_PROXY "http://%HOSTH%:%PORTH%"
  setx /M HTTPS_PROXY "http://%HOSTH%:%PORTH%"
  call git config --global https.proxy "http://%HOSTH%:%PORTH%"
  call npm config set http "http://%HOSTH%:%PORTH%"
  call npm config set https-proxy "http://%HOSTH%:%PORTH%"
  call proxy-setup h
GOTO:EOF
'@
$tmp = "$env:TEMP\ps_alias_changeip.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
