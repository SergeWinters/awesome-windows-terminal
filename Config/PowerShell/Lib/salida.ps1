<# Modo Compatibilidad #>
$batContent = @'
@echo off
powershell -NoProfile -ExecutionPolicy Bypass -Command "& {Get-ChildItem -File | ForEach-Object { \"===== $($_.Name) =====\" | Out-File -Append salida.txt; Get-Content $_.FullName | Out-File -Append salida.txt; \"`n\" | Out-File -Append salida.txt } }"
'@
$tmp = "$env:TEMP\ps_alias_salida.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
