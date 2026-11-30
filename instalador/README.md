# Instalador

## Windows: método recomendado

Este método funciona desde cualquier ubicación de PowerShell. No necesitas descargar manualmente el ZIP ni ejecutar `cd`.

1. Presiona `Win + R`.
2. Escribe `powershell` y presiona `Enter`.
3. Pega esta línea completa:

```powershell
Set-ExecutionPolicy -Scope Process Bypass; $script=Join-Path $env:TEMP 'instalar-agente-creador.ps1'; Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/abcmexico/agente-creador-de-agentes/main/instalador/instalar-desde-github.ps1' -OutFile $script; & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $script -EjecutarPruebas
```

La línea crea o encuentra la carpeta `ChatGPT`, descarga el ZIP, lo descomprime temporalmente, ejecuta las pruebas e instala en:

```text
C:\Users\<tu usuario>\OneDrive\Documentos\ChatGPT\Creador de Agentes
```

Puedes ejecutarla aunque PowerShell muestre:

```text
PS C:\Users\<tu usuario>>
```

No agregues una barra invertida `\` al final de la línea. La URL debe contener `https://`.

## Windows: instalación manual

Solo usa esta opción si ya descargaste y descomprimiste el ZIP:

1. Descarga el ZIP desde GitHub con **Code → Download ZIP**.
2. Presiona `Win + E` para abrir el Explorador de archivos.
3. Abre **Descargas** y extrae el ZIP.
4. Abre la carpeta `agente-creador-de-agentes-main`.
5. Abre `instalador` y haz doble clic en `instalar.bat`.

No ejecutes rutas como `.\instalador` desde `C:\Users\<tu usuario>`; esa ruta solo existe dentro de la carpeta descargada.

## Windows: ejecutar después de instalar

Cuando termine la instalación, ejecuta en PowerShell:

```powershell
& "$env:USERPROFILE\OneDrive\Documentos\ChatGPT\Creador de Agentes\agente-creador.ps1"
```

## macOS y Linux — no ejecutar en Windows

Las instrucciones siguientes son únicamente para macOS o Linux. No ejecutes `chmod`, `./agente-creador` ni rutas con `$HOME` en PowerShell de Windows.

```bash
chmod +x instalador/instalar.sh
./instalador/instalar.sh "$HOME/AgenteCreadorDeAgentes"
cd "$HOME/AgenteCreadorDeAgentes"
./agente-creador
```

## Requisitos

- Python 3.10 o posterior.
- El instalador verifica Python y trata de instalarlo con `winget` si no está disponible.
- Si `requirements.txt` contiene dependencias, el instalador las instala automáticamente.
- La versión actual solo declara la biblioteca estándar de Python.
- El instalador no solicita ni guarda contraseñas, tokens o claves API.

