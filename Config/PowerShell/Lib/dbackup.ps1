<# Modo Compatibilidad #>
$batContent = @'
@echo off
set /p imagename=Introduce el nombre de la imagen que quieres respaldar: 
set /p filename=Introduce el nombre del archivo de respaldo (ej. backup_image.tar): 

:: Crear un backup de la imagen
docker save %imagename% -o %filename%

echo Copia de seguridad de la imagen %imagename% realizada con éxito en %filename%
echo Ahora se hará copia de los volúmenes asociados...

:: Aquí podrías agregar un proceso de backup para los volúmenes si es necesario, utilizando `docker volume`
:: Por ejemplo, para copiar un volumen:
:: docker run --rm -v nombre_del_volumen:/data -v /ruta/local:/backup alpine cp -a /data /backup
'@
$tmp = "$env:TEMP\ps_alias_dbackup.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
