<# Modo Compatibilidad #>
$batContent = @'
@echo off
set /p container=Introduce el nombre o ID del contenedor que quieres detener y respaldar: 
set /p imagename=Introduce el nombre para la imagen de respaldo: 

:: Detener el contenedor
docker stop %container%

:: Crear la imagen a partir del contenedor detenido
docker commit %container% %imagename%

:: Opcionalmente, puedes exportar el contenedor también:
:: docker export %container% -o %imagename%.tar

echo Copia de seguridad realizada con éxito. Imagen %imagename% creada.
'@
$tmp = "$env:TEMP\ps_alias_dstopbackup.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
