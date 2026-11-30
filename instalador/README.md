# Instalador

El repositorio incluye instaladores explícitos para copiar el Agente creador de Agentes a una carpeta de uso y dejar listo un lanzador.

## Windows

El instalador busca automáticamente una carpeta llamada `ChatGPT` en las ubicaciones habituales de Documentos. Cuando la encuentra, crea y utiliza:

```text
ChatGPT\Creador de Agentes
```

### Abrir PowerShell con teclado

1. Presiona `Win + R` para abrir **Ejecutar**.
2. Escribe `powershell`.
3. Presiona `Enter`.

También puedes presionar la tecla `Win`, escribir **PowerShell** y presionar `Enter`.

### Ejecutar la instalación

En PowerShell, ve a la carpeta donde descomprimiste el repositorio. Una forma sencilla es escribir `cd `, arrastrar la carpeta del repositorio a la ventana de PowerShell y presionar `Enter`.

Después ejecuta:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\instalador\instalar.ps1
```

El destino predeterminado será:

```text
%USERPROFILE%\OneDrive\Documentos\ChatGPT\Creador de Agentes
```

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

También puedes usar `instalar.bat` con doble clic o desde CMD.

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

