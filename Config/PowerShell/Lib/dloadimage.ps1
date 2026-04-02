<# Modo Compatibilidad #>
$batContent = @'
@echo off
set /p imagename=Introduce el nombre de la imagen que quieres descargar (ej. ubuntu:latest): 

docker pull %imagename%
echo Imagen %imagename% descargada con éxito.
'@
$tmp = "$env:TEMP\ps_alias_dloadimage.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
