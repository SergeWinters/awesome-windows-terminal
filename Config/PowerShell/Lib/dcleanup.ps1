<# Modo Compatibilidad #>
$batContent = @'
@echo off
echo Limpiando contenedores detenidos...
docker container prune -f

echo Limpiando imágenes no utilizadas...
docker image prune -a -f

echo Limpiando volúmenes no utilizados...
docker volume prune -f

echo Limpieza completa.
'@
$tmp = "$env:TEMP\ps_alias_dcleanup.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
