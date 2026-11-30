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

Para instalar el creador, consulta [`INSTALACION.md`](INSTALACION.md). En Windows basta pegar una línea en PowerShell: descarga el bootstrap, crea la carpeta `ChatGPT`, descarga y descomprime el ZIP, verifica Python 3.10+ e instala las dependencias declaradas. En macOS/Linux usa `instalador/instalar.sh`.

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

