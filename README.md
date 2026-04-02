## Instalación

1. Clona o descarga este repositorio en la carpeta que prefieras (local o en la nube como OneDrive).
2. Abre PowerShell como administrador, navega hasta la carpeta del repositorio y ejecuta el instalador:
   ```powershell
   .\install.ps1
   
3. Cierra y vuelve a abrir tu terminal. Ejecuta el comando de instalación de dependencias para descargar los módulos, fuentes e IAs:

Install-Pijadas

Con esta estructura, el código es completamente agnóstico. El comando `$PSScriptRoot` absorbe la ruta absoluta de la máquina de cada usuario y la deja fijada en su `$PROFILE` de forma nativa.