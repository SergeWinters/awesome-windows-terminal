<# Modo Compatibilidad #>
$batContent = @'
@echo off
setlocal enabledelayedexpansion

:: Configuración interactiva del servidor MariaDB/MySQL
set /p MYSQL_USER="Usuario MySQL (default=root): "
if "%MYSQL_USER%"=="" set MYSQL_USER=root
set /p MYSQL_PASSWORD="Password MySQL: "
set /p MYSQL_HOST="Host MySQL (default=localhost): "
if "%MYSQL_HOST%"=="" set MYSQL_HOST=localhost

echo **********************************************
echo * Importador de Bases de Datos MariaDB/MySQL *
echo **********************************************
echo.
echo Este script realizará las siguientes acciones:
echo 1. Detectar archivos .sql en el directorio actual
echo 2. Crear las bases de datos correspondientes
echo 3. Importar los datos de cada archivo SQL
echo.
echo Archivos detectados:
echo -------------------

:: Mostrar archivos SQL encontrados
dir /b *_20250602_955.sql

echo.
echo **********************************************
echo.
pause

:: Procesar cada archivo SQL
for %%f in (*_20250602_955.sql) do (
    :: Extraer correctamente el nombre de la base de datos
    set "FILENAME=%%~nf"
    set "DB_NAME=!FILENAME:_20250602_955=!"
    
    echo.
    echo Procesando archivo: %%f
    echo Nombre de base de datos: !DB_NAME!
    
    :: Crear la base de datos
    echo Creando base de datos: !DB_NAME!
    mysql -h%MYSQL_HOST% -u%MYSQL_USER% %MYSQL_PASSWORD% -e "CREATE DATABASE IF NOT EXISTS `!DB_NAME!` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
    
    :: Importar el archivo SQL
    echo Importando datos a !DB_NAME!...
    mysql -h%MYSQL_HOST% -u%MYSQL_USER% %MYSQL_PASSWORD% !DB_NAME! < "%%f"
    
    if errorlevel 1 (
        echo [ERROR] Fallo al importar !DB_NAME!
    ) else (
        echo [ÉXITO] Importación completada para !DB_NAME!
    )
)

echo.
echo **********************************************
echo * ¡Proceso de importación finalizado!        *
echo **********************************************
echo.
pause
'@
$tmp = "$env:TEMP\ps_alias_db_import.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
