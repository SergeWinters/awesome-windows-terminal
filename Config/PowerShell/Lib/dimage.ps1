<# Modo Compatibilidad #>
$batContent = @'
@echo off
set /p container=Introduce el nombre o ID del contenedor que quieres convertir en imagen: 
set /p imagename=Introduce el nombre para la nueva imagen: 

docker commit %container% %imagename%
echo Imagen creada exitosamente como %imagename%
'@
$tmp = "$env:TEMP\ps_alias_dimage.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
