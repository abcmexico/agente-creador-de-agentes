# Instalación del Agente creador de Agentes

## Windows: método recomendado

Este procedimiento parte de una ventana nueva de PowerShell y no presupone que exista una carpeta en `Downloads`.

1. Presiona `Win + R`.
2. Escribe `powershell` y presiona `Enter`.
3. Pega esta línea completa:

```powershell
Set-ExecutionPolicy -Scope Process Bypass; $script=Join-Path $env:TEMP 'instalar-agente-creador.ps1'; Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/abcmexico/agente-creador-de-agentes/main/instalador/instalar-desde-github.ps1' -OutFile $script; & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $script -EjecutarPruebas
```

Esta línea:

1. Encuentra o crea la carpeta `ChatGPT`.
2. Crea `ChatGPT\Creador de Agentes`.
3. Descarga el ZIP desde GitHub.
4. Lo descomprime en una carpeta temporal.
5. Ejecuta la instalación y las pruebas.

La instalación quedará en:

```text
C:\Users\<tu usuario>\OneDrive\Documentos\ChatGPT\Creador de Agentes
```

El comando funciona aunque el prompt muestre `PS C:\Users\<tu usuario>>`. No ejecutes `cd` hacia `Downloads` salvo que hayas comprobado que esa carpeta existe.

## Windows: opción manual

Si ya tienes el ZIP descargado:

1. Presiona `Win + E`.
2. Abre **Descargas**.
3. Extrae el ZIP.
4. Abre `agente-creador-de-agentes-main`.
5. Abre `instalador`.
6. Haz doble clic en `instalar.bat`.

La opción manual no requiere escribir comandos. La carpeta `instalador` debe estar dentro de la carpeta extraída; no está directamente en `C:\Users\<tu usuario>`.

## Ejecutar el creador después de instalar

En Windows, abre PowerShell y ejecuta:

```powershell
& "$env:USERPROFILE\OneDrive\Documentos\ChatGPT\Creador de Agentes\agente-creador.ps1"
```

El creador hará la entrevista, presentará el diseño y solo generará el agente después de que escribas `APROBAR`.

Después de este punto, no continúes con las instrucciones de macOS/Linux si estás usando Windows PowerShell.

## macOS y Linux — no ejecutar en Windows

Las instrucciones siguientes son únicamente para macOS o Linux. No ejecutes `chmod`, `./agente-creador` ni rutas con `$HOME` en PowerShell de Windows.

```bash
chmod +x instalador/instalar.sh
./instalador/instalar.sh "$HOME/AgenteCreadorDeAgentes"
```

## Requisitos y seguridad

- Python 3.10 o posterior.
- El instalador verifica Python e instala las dependencias declaradas en `requirements.txt`.
- La versión actual no declara paquetes externos.
- El instalador no configura cuentas ni solicita credenciales.
- Los adaptadores de Google Drive, OneDrive y otras plataformas no contienen secretos.

