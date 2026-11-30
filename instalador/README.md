# Instalador

El repositorio incluye instaladores explícitos para copiar el Agente creador de Agentes a una carpeta de uso y dejar listo un lanzador.

## Windows

Desde PowerShell, dentro de la carpeta del repositorio:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\instalador\instalar.ps1
```

Por defecto instala en:

```text
%USERPROFILE%\AgenteCreadorDeAgentes
```

Para elegir otra carpeta:

```powershell
.\instalador\instalar.ps1 -Destino 'C:\Trabajo\MiAgenteCreador'
```

Para crear un entorno virtual aislado y ejecutar las pruebas:

```powershell
.\instalador\instalar.ps1 -CrearEntornoVirtual -EjecutarPruebas
```

Después ejecuta:

```powershell
cd "$env:USERPROFILE\AgenteCreadorDeAgentes"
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

