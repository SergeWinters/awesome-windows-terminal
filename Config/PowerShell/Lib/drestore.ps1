<# Modo Compatibilidad #>
$batContent = @'
@echo off
set /p imagename=Introduce el nombre del archivo de respaldo de la imagen (ej. backup_image.tar): 

:: Restaurar la imagen desde un archivo .tar
docker load -i %imagename%

:: Si tienes un archivo .tar de un contenedor, lo puedes exportar de nuevo:
:: docker import %imagename%

echo Restauración completada.
'@
$tmp = "$env:TEMP\ps_alias_drestore.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
