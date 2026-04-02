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
set MYSQLDUMP_PATH=mysqldump

:: Configuración de directorios
set BACKUP_ROOT=Z:\backup\MySQL_Backups
set BACKUP_DIR=%BACKUP_ROOT%\%date:~-4,4%%date:~-7,2%%date:~-10,2%
set LOG_FILE=%BACKUP_DIR%\backup_log.txt

:: Crear directorio de backup si no existe
if not exist "%BACKUP_DIR%" (
    mkdir "%BACKUP_DIR%"
    echo Directorio creado: %BACKUP_DIR% >> "%LOG_FILE%"
)

:: Obtener timestamp para nombres de archivo
set TIMESTAMP=%time:~0,2%%time:~3,2%
set TIMESTAMP=%TIMESTAMP: =0%

:: Obtener lista de bases de datos
echo Obteniendo lista de bases de datos... >> "%LOG_FILE%"
mysql -h%MYSQL_HOST% -u%MYSQL_USER% -p%MYSQL_PASSWORD% -e "SHOW DATABASES;" --skip-column-names | findstr /v "information_schema performance_schema mysql sys" > "%BACKUP_DIR%\databases.txt"

:: Iniciar backup
echo Iniciando proceso de backup... >> "%LOG_FILE%"
echo ********************************************** >> "%LOG_FILE%"
echo * Backup iniciado: %date% %time% >> "%LOG_FILE%"
echo ********************************************** >> "%LOG_FILE%"

:: Procesar cada base de datos
for /f "tokens=*" %%d in (%BACKUP_DIR%\databases.txt) do (
    set DB_NAME=%%d
    set OUTPUT_FILE="%BACKUP_DIR%\!DB_NAME!_%date:~-4,4%%date:~-7,2%%date:~-10,2%_%TIMESTAMP%.sql"
    
    echo. >> "%LOG_FILE%"
    echo Backup de !DB_NAME! iniciado: %time% >> "%LOG_FILE%"
    
    :: Comando mysqldump con opciones para máxima compatibilidad
    %MYSQLDUMP_PATH% -h%MYSQL_HOST% -u%MYSQL_USER% -p%MYSQL_PASSWORD% ^
        --single-transaction ^
        --routines ^
        --triggers ^
        --events ^
        --no-create-db ^
        --skip-add-drop-table ^
        --skip-comments ^
        --skip-set-charset ^
        --default-character-set=utf8mb4 ^
        !DB_NAME! > !OUTPUT_FILE!
    
    :: Comprimir el backup (opcional, requiere 7-Zip)
    REM "C:\Program Files\7-Zip\7z.exe" a "!OUTPUT_FILE!.7z" "!OUTPUT_FILE!"
    REM del "!OUTPUT_FILE!"
    
    if errorlevel 1 (
        echo [ERROR] Backup fallido para !DB_NAME! >> "%LOG_FILE%"
    ) else (
        echo [EXITO] Backup completado: !OUTPUT_FILE! >> "%LOG_FILE%"
        echo Tamaño: %%~zF bytes >> "%LOG_FILE%"
    )
)

:: Limpiar archivo temporal
del "%BACKUP_DIR%\databases.txt"

:: Finalizar backup
echo. >> "%LOG_FILE%"
echo ********************************************** >> "%LOG_FILE%"
echo * Backup completado: %date% %time% >> "%LOG_FILE%"
echo * Archivos guardados en: %BACKUP_DIR% >> "%LOG_FILE%"
echo ********************************************** >> "%LOG_FILE%"

:: Mostrar resumen en pantalla
type "%LOG_FILE%"
echo.
echo Backup completado. Ver detalles en: %LOG_FILE%
pause
'@
$tmp = "$env:TEMP\ps_alias_db_backup.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
