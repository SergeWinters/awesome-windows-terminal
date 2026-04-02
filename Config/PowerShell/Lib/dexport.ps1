<# Modo Compatibilidad #>
$batContent = @'
@echo off
set /p container=Introduce el nombre o ID del contenedor que quieres exportar: 
set /p filename=Introduce el nombre del archivo de salida (ej. backup.tar): 

docker export %container% -o %filename%
echo Contenedor exportado exitosamente a %filename%
'@
$tmp = "$env:TEMP\ps_alias_dexport.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
