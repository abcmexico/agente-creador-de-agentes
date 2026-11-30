# Instalación del Agente creador de Agentes

Esta es la guía principal para instalar la versión ejecutable del repositorio.

## 1. Descargar el repositorio

En GitHub selecciona **Code → Download ZIP** y descomprime el archivo, o clónalo:

```bash
git clone https://github.com/abcmexico/agente-creador-de-agentes.git
cd agente-creador-de-agentes
```

### Método recomendado desde cualquier ubicación

Si todavía no tienes el ZIP descargado, no ejecutes `cd` hacia `Downloads`. Abre PowerShell con `Win + R`, escribe `powershell`, presiona `Enter` y pega este bloque completo:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
$script = Join-Path $env:TEMP 'instalar-agente-creador.ps1'
Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/abcmexico/agente-creador-de-agentes/main/instalador/instalar-desde-github.ps1' -OutFile $script
& powershell.exe -NoProfile -ExecutionPolicy Bypass -File $script -EjecutarPruebas
```

Este bloque funciona aunque PowerShell muestre `PS C:\Users\HP SPECTRE>`. Crea la carpeta `ChatGPT`, descarga el ZIP, lo descomprime temporalmente y ejecuta la instalación en `ChatGPT\Creador de Agentes`.

### Recorrido alternativo para una persona que empieza

1. En GitHub selecciona **Code → Download ZIP**.
2. Presiona `Win + E` para abrir el Explorador de archivos.
3. Abre **Descargas** y extrae el ZIP.
4. Abre `agente-creador-de-agentes-main`.
5. Entra en `instalador` y haz doble clic en `instalar.bat`.

Esta opción no requiere escribir la ruta del instalador en PowerShell. Solo aplica si ya descargaste y descomprimiste el ZIP.

### Instalación completa desde PowerShell, sin descargar manualmente

Si quieres que PowerShell cree la carpeta, descargue el ZIP y lo descomprima, abre PowerShell con `Win + R`, escribe `powershell` y pega este bloque completo:

```powershell
$ErrorActionPreference = 'Stop'
$carpetaChatGPT = Join-Path $env:USERPROFILE 'OneDrive\Documentos\ChatGPT'
New-Item -ItemType Directory -Force -Path $carpetaChatGPT | Out-Null
$destino = Join-Path $carpetaChatGPT 'Creador de Agentes'
$trabajo = Join-Path $env:TEMP ('agente-creador-' + [guid]::NewGuid().ToString('N'))
$zip = Join-Path $trabajo 'agente-creador-de-agentes-main.zip'
New-Item -ItemType Directory -Force -Path $trabajo | Out-Null
Invoke-WebRequest -Uri 'https://github.com/abcmexico/agente-creador-de-agentes/archive/refs/heads/main.zip' -OutFile $zip
Expand-Archive -LiteralPath $zip -DestinationPath $trabajo -Force
$repo = Join-Path $trabajo 'agente-creador-de-agentes-main'
& powershell.exe -NoProfile -ExecutionPolicy Bypass -File (Join-Path $repo 'instalador\instalar.ps1') -Destino $destino -CrearEntornoVirtual -EjecutarPruebas
Remove-Item -LiteralPath $trabajo -Recurse -Force
```

Este bloque instala en:

```text
%USERPROFILE%\OneDrive\Documentos\ChatGPT\Creador de Agentes
```

Si la carpeta `ChatGPT` está en otra ubicación, modifica `$carpetaChatGPT` antes de ejecutarlo.

Antes de ejecutar el instalador, PowerShell debe estar en la raíz del repositorio. Si descargaste el ZIP y lo descomprimiste en Descargas, usa:

```powershell
cd "$env:USERPROFILE\Downloads\agente-creador-de-agentes-main"
Test-Path ".\instalador\instalar.ps1"
```

El resultado debe ser `True`. Si es `False`, sustituye la ruta por la carpeta donde descomprimiste el repositorio. La carpeta correcta contiene `AGENTS.md`, `README.md` e `instalador`.

## 2. Windows

### Abrir PowerShell con teclado

1. Presiona `Win + R`.
2. Escribe `powershell`.
3. Presiona `Enter`.

Otra opción es presionar `Win`, escribir **PowerShell** y presionar `Enter`.

En PowerShell, cambia a la carpeta donde descomprimiste el repositorio. Puedes escribir `cd `, arrastrar la carpeta a la ventana y presionar `Enter`.

También puedes abrir PowerShell directamente en la carpeta correcta desde el Explorador: presiona `Alt + D`, escribe `powershell` y presiona `Enter`. La ventana debe abrirse en `agente-creador-de-agentes-main`.

Ejecuta:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\instalador\instalar.ps1 -CrearEntornoVirtual -EjecutarPruebas
```

Este comando solo se puede ejecutar dentro de la carpeta raíz descargada. Si PowerShell muestra únicamente `PS C:\Users\HP SPECTRE>`, utiliza el método recomendado de instalación desde cualquier ubicación que aparece al principio de esta guía.

El instalador buscará la carpeta `ChatGPT` en Documentos y creará dentro de ella la carpeta:

```text
ChatGPT\Creador de Agentes
```

En la configuración habitual de OneDrive, la ruta será:

```text
%USERPROFILE%\OneDrive\Documentos\ChatGPT\Creador de Agentes
```

También puedes abrir `instalador\instalar.bat` desde el Explorador de archivos; usará el mismo destino automático.

Si quieres otra ubicación:

```powershell
.\instalador\instalar.ps1 -Destino 'C:\Trabajo\Creador de Agentes'
```

## 3. macOS o Linux

```bash
chmod +x instalador/instalar.sh
./instalador/instalar.sh "$HOME/AgenteCreadorDeAgentes"
```

## 4. Ejecutar el creador

Windows:

```powershell
& "$env:USERPROFILE\OneDrive\Documentos\ChatGPT\Creador de Agentes\agente-creador.ps1"
```

macOS/Linux:

```bash
"$HOME/AgenteCreadorDeAgentes/agente-creador"
```

El programa hará la entrevista, presentará el diseño y solo generará el agente después de que escribas `APROBAR`.

## 5. Salidas

Los agentes generados quedan en la carpeta `salidas/` de la instalación. Cada paquete contiene la estructura del agente y un archivo ZIP.

## Requisitos y seguridad

- Python 3.10 o posterior.
- No hay dependencias externas en esta versión.
- El instalador no configura cuentas ni solicita credenciales.
- Las instrucciones para conectar Google Drive, OneDrive y otras plataformas se generan como adaptadores, no como secretos.

Para ver detalles adicionales, consulta [`instalador/README.md`](instalador/README.md).

