# Instalador

El repositorio incluye instaladores explícitos para copiar el Agente creador de Agentes a una carpeta de uso y dejar listo un lanzador.

## Windows

El instalador busca automáticamente una carpeta llamada `ChatGPT` en las ubicaciones habituales de Documentos. Cuando la encuentra, crea y utiliza:

```text
ChatGPT\Creador de Agentes
```

### Opción sencilla: sin escribir comandos

1. Descarga el ZIP desde GitHub con **Code → Download ZIP**.
2. Abre el Explorador de archivos con `Win + E`.
3. Entra en **Descargas** y extrae el ZIP.
4. Abre la carpeta `agente-creador-de-agentes-main`.
5. Abre la carpeta `instalador`.
6. Haz doble clic en `instalar.bat`.

El instalador buscará la carpeta `ChatGPT` y creará `Creador de Agentes` automáticamente.

### Abrir PowerShell con teclado

1. Presiona `Win + R` para abrir **Ejecutar**.
2. Escribe `powershell`.
3. Presiona `Enter`.

También puedes presionar la tecla `Win`, escribir **PowerShell** y presionar `Enter`.

### Ejecutar la instalación desde PowerShell

Antes de ejecutar el instalador debes estar dentro de la raíz del repositorio, es decir, en la carpeta que contiene `AGENTS.md`, `README.md` e `instalador`.

La forma más segura de abrir PowerShell en esa carpeta es:

1. Abre `agente-creador-de-agentes-main` en el Explorador de archivos.
2. Presiona `Alt + D` para seleccionar la barra de direcciones.
3. Escribe `powershell` y presiona `Enter`.

La ventana debe mostrar una ruta terminada en `agente-creador-de-agentes-main`, no solamente `C:\Users\HP SPECTRE`.

Si descargaste el ZIP desde GitHub y quedó en Descargas:

```powershell
cd "$env:USERPROFILE\Downloads\agente-creador-de-agentes-main"
Test-Path ".\instalador\instalar.ps1"
```

El segundo comando debe devolver `True`. Si devuelve `False`, cambia la ruta por la carpeta donde realmente descomprimiste el repositorio. Otra forma es escribir `cd `, arrastrar la carpeta del repositorio a la ventana de PowerShell y presionar `Enter`.

Una vez dentro de la carpeta correcta, ejecuta:

Después ejecuta:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\instalador\instalar.ps1
```

El destino predeterminado será:

```text
%USERPROFILE%\OneDrive\Documentos\ChatGPT\Creador de Agentes
```

Si descomprimiste el repositorio directamente dentro de esa carpeta, el instalador detectará que ya está en el destino y continuará sin copiarse sobre sí mismo.

Si tu carpeta `ChatGPT` está en otra ubicación, puedes comprobarla así:

```powershell
Test-Path "$env:USERPROFILE\OneDrive\Documentos\ChatGPT"
```

Si devuelve `False`, indica la ruta manualmente con `-Destino`.

Para elegir otra carpeta:

```powershell
.\instalador\instalar.ps1 -Destino 'C:\Trabajo\Creador de Agentes'
```

Para crear un entorno virtual aislado y ejecutar las pruebas:

```powershell
.\instalador\instalar.ps1 -CrearEntornoVirtual -EjecutarPruebas
```

Después ejecuta:

```powershell
cd "$env:USERPROFILE\OneDrive\Documentos\ChatGPT\Creador de Agentes"
.\agente-creador.ps1
```

También puedes usar `instalar.bat` con doble clic, como se explicó arriba.

## macOS y Linux

```bash
chmod +x instalador/instalar.sh
./instalador/instalar.sh "$HOME/AgenteCreadorDeAgentes"
cd "$HOME/AgenteCreadorDeAgentes"
./agente-creador
```

## Requisitos

- Python 3.10 o posterior.
- No requiere paquetes externos para la primera versión.
- El instalador no solicita ni guarda contraseñas, tokens o claves API.

## Qué instala

- El creador portable y su `AGENTS.md`.
- La CLI en `src/`.
- Las plantillas mínima y profesional.
- La documentación y las pruebas.
- Un lanzador (`agente-creador.ps1` o `agente-creador`).
- La carpeta `salidas/` para los paquetes generados.

