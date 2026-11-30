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

Para instalar el creador, consulta [`INSTALACION.md`](INSTALACION.md). En Windows, la opción sencilla es descargar el ZIP, abrir `agente-creador-de-agentes-main\instalador` y hacer doble clic en `instalar.bat`; el instalador busca la carpeta `ChatGPT` y crea dentro `Creador de Agentes`. En macOS/Linux usa `instalador/instalar.sh`. El instalador crea un lanzador y puede preparar un entorno virtual y ejecutar las pruebas.

## Uso como instrucciones de IA

Abre `agente-creador/AGENTS.md` en la herramienta de IA elegida y pídele que inicie una entrevista. Ese archivo contiene el comportamiento portable del agente creador; la CLI proporciona una ruta ejecutable y reproducible para generar la misma estructura.

## Plantillas

- [`plantillas/agente-minimo`](plantillas/agente-minimo): cuatro carpetas, `AGENTS.md`, memoria vacía y guía breve.
- [`plantillas/agente-profesional`](plantillas/agente-profesional): estructura ampliada, skill de ejemplo, adaptadores de destino, reglas de aprobación y documentación operativa.

## Decisiones de diseño

La solución no publica ni configura cuentas externas automáticamente. Genera los archivos y las instrucciones necesarias; la conexión a una plataforma, una carpeta sincronizada o un bot requiere la aprobación y las credenciales del usuario.

Consulta [`docs/especificacion.md`](docs/especificacion.md) y [`docs/arquitectura.md`](docs/arquitectura.md) para conocer el alcance de esta primera versión.

