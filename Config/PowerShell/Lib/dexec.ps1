<# Modo Compatibilidad #>
$batContent = @'
@echo off
setlocal enabledelayedexpansion

:: Listar todos los contenedores activos con docker ps y eliminar la cabecera
for /f "tokens=1,2* delims= " %%a in ('docker ps --format "{{.ID}} {{.Names}}"') do (
    set /a counter+=1
    echo !counter!. %%b
    set container[!counter!]=%%a
)

:: Preguntar al usuario qué contenedor ejecutar
set /p choice=Selecciona el contenedor (número): 

:: Ejecutar el docker exec en el contenedor seleccionado
if defined container[%choice%] (
    docker exec -it !container[%choice%]! /bin/bash
) else (
    echo Opción no válida. Por favor, elige un número válido.
)

endlocal
'@
$tmp = "$env:TEMP\ps_alias_dexec.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
