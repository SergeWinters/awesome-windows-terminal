<# Modo Compatibilidad #>
$batContent = @'
@echo off
setlocal enabledelayedexpansion

set /p "BASE_DIR=Introduce el directorio base de proyectos (default D:\proyectos-composers): "
if "%BASE_DIR%"=="" set "BASE_DIR=D:\proyectos-composers"

echo ===================================================
echo ANALIZANDO DIRECTORIOS EN BUSCA DE BASURA...
echo ===================================================
echo.

set "found=0"

:: Fase 1: Escaneo y Listado (Dry Run)
for /d %%I in ("%BASE_DIR%\*") do (
    if exist "%%I\.venv" (
        echo [SE BORRARA] %%I\.venv
        set "found=1"
    )
    if exist "%%I\venv" (
        echo [SE BORRARA] %%I\venv
        set "found=1"
    )
    if exist "%%I\node_modules" (
        echo [SE BORRARA] %%I\node_modules
        set "found=1"
    )
    if exist "%%I\dist" (
        echo [SE BORRARA] %%I\dist
        set "found=1"
    )
    if exist "%%I\build" (
        echo [SE BORRARA] %%I\build
        set "found=1"
    )
)

if "%found%"=="0" (
    echo No se ha encontrado ninguna carpeta basura para limpiar.
    echo.
    pause
    exit /b
)

echo.
echo ===================================================
choice /C SN /M "ATENCION: ¿Desea eliminar permanentemente estas carpetas?"
if errorlevel 2 (
    echo.
    echo Operacion cancelada por el usuario. No se ha borrado nada.
    pause
    exit /b
)

echo.
echo ===================================================
echo ELIMINANDO DIRECTORIOS...
echo ===================================================

:: Fase 2: Borrado real
for /d %%I in ("%BASE_DIR%\*") do (
    if exist "%%I\.venv" (
        echo Eliminando %%I\.venv...
        rd /s /q "%%I\.venv"
    )
    if exist "%%I\venv" (
        echo Eliminando %%I\venv...
        rd /s /q "%%I\venv"
    )
    if exist "%%I\node_modules" (
        echo Eliminando %%I\node_modules...
        rd /s /q "%%I\node_modules"
    )
    if exist "%%I\dist" (
        echo Eliminando %%I\dist...
        rd /s /q "%%I\dist"
    )
    if exist "%%I\build" (
        echo Eliminando %%I\build...
        rd /s /q "%%I\build"
    )
)

echo.
echo Limpieza selectiva terminada con exito.
pause
'@
$tmp = "$env:TEMP\ps_alias_cleanprojects.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
