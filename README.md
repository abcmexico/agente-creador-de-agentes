# Agente creador de Agentes

Sistema en español para entrevistar a cualquier persona, diseñar un agente adaptado a su necesidad y generar un paquete reutilizable para distintas herramientas de IA.

## Qué incluye

- Entrevista abierta y adaptativa.
- Diseño previo para revisión y aprobación.
- Generación de una carpeta descargable.
- Archivos Markdown portables.
- Plantilla mínima para comenzar rápido.
- Plantilla profesional para flujos complejos.
- Adaptadores opcionales para carpeta local, Google Drive, OneDrive, ChatGPT/Codex, Claude, Gemini/Antigravity y Telegram.
- Archivo `AGENTS.md`, contexto, skills, memoria y proyectos.
- ZIP del agente generado.

## Flujo

```text
Entrevista → diseño → aprobación → generación → validación → paquete ZIP
```

El creador puede diseñar agentes de negocio, agentes técnicos o una combinación de ambos. Pregunta por objetivo, usuario, entradas, tareas, resultados, herramientas, memoria, autonomía, validación, seguridad y destino.

## Uso rápido

Requiere Python 3.10 o posterior y no necesita instalar dependencias.

```powershell
python src/creador_agentes.py
```

El programa guarda los paquetes aprobados en `salidas/`. Para una prueba automatizada:

```powershell
python src/creador_agentes.py --demo --aprobar
```

## Instalador

### Windows: empieza aquí

Si PowerShell muestra `PS C:\Users\<tu usuario>>`, pega esta línea completa. No ejecutes `cd`, `chmod` ni `./agente-creador`:

```powershell
Set-ExecutionPolicy -Scope Process Bypass; $script=Join-Path $env:TEMP 'instalar-agente-creador.ps1'; Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/abcmexico/agente-creador-de-agentes/main/instalador/instalar-desde-github.ps1' -OutFile $script; & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $script -EjecutarPruebas
```

Cuando termine con `Instalación desde GitHub completada`, inicia el creador con:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
& "$env:USERPROFILE\OneDrive\Documentos\ChatGPT\Creador de Agentes\agente-creador.ps1"
```

La guía completa está en [`INSTALACION.md`](INSTALACION.md). Para macOS/Linux usa únicamente la sección específica de ese sistema en [`instalador/README.md`](instalador/README.md).

## Cómo empezar en Codex, Claude y Gemini

Después de instalar, consulta [`docs/inicio-en-plataformas.md`](docs/inicio-en-plataformas.md). En cualquier IA, abre o conecta la carpeta `agente-creador`, pide que lea `AGENTS.md` y escribe:

> Lee y sigue `agente-creador/AGENTS.md`. Inicia la entrevista adaptativa para crear un agente y espera mi aprobación antes de generar archivos.

La CLI local también puede iniciarse con `python src/creador_agentes.py`.

## Uso como instrucciones de IA

Abre `agente-creador/AGENTS.md` en la herramienta de IA elegida y pídele que inicie una entrevista. Ese archivo contiene el comportamiento portable del agente creador; la CLI proporciona una ruta ejecutable y reproducible para generar la misma estructura.

## Plantillas

- [`plantillas/agente-minimo`](plantillas/agente-minimo): cuatro carpetas, `AGENTS.md`, memoria vacía y guía breve.
- [`plantillas/agente-profesional`](plantillas/agente-profesional): estructura ampliada, skill de ejemplo, adaptadores de destino, reglas de aprobación y documentación operativa.

## Decisiones de diseño

La solución no publica ni configura cuentas externas automáticamente. Genera los archivos y las instrucciones necesarias; la conexión a una plataforma, una carpeta sincronizada o un bot requiere la aprobación y las credenciales del usuario.

Consulta [`docs/especificacion.md`](docs/especificacion.md) y [`docs/arquitectura.md`](docs/arquitectura.md) para conocer el alcance de esta primera versión.

## Licencia y responsabilidad

[CC BY-NC 4.0 y aviso sin garantías](LICENSE.md). El material se entrega tal cual, sujeto a los límites previstos por la ley.
