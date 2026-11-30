# Instalación del Agente creador de Agentes

Esta es la guía principal para instalar la versión ejecutable del repositorio.

## 1. Descargar el repositorio

En GitHub selecciona **Code → Download ZIP** y descomprime el archivo, o clónalo:

```bash
git clone https://github.com/abcmexico/agente-creador-de-agentes.git
cd agente-creador-de-agentes
```

## 2. Windows

### Abrir PowerShell con teclado

1. Presiona `Win + R`.
2. Escribe `powershell`.
3. Presiona `Enter`.

Otra opción es presionar `Win`, escribir **PowerShell** y presionar `Enter`.

En PowerShell, cambia a la carpeta donde descomprimiste el repositorio. Puedes escribir `cd `, arrastrar la carpeta a la ventana y presionar `Enter`.

Ejecuta:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\instalador\instalar.ps1 -CrearEntornoVirtual -EjecutarPruebas
```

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

