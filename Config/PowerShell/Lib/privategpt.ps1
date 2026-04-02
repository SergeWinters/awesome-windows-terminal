<# Modo Compatibilidad #>
$batContent = @'
@echo off
REM Cambiar a la unidad D:
D:

REM Navegar al directorio del proyecto
cd D:\proyectos-composers\private-gpt

REM Crear el entorno virtual (si no existe)
if not exist ".venv\" (
    python -m venv .venv
)

REM Activar el entorno virtual y ejecutar make run
call .venv\Scripts\activate.bat && make run

pause
'@
$tmp = "$env:TEMP\ps_alias_privategpt.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
