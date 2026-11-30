# Arquitectura

## Capas

### 1. Creador portable

`agente-creador/AGENTS.md` define el comportamiento que puede copiarse a un proyecto, una carpeta o las instrucciones de una IA. Su función es entrevistar, sintetizar, presentar el diseño, esperar aprobación y generar o solicitar el paquete correspondiente.

### 2. Creador ejecutable

`src/creador_agentes.py` implementa una versión reproducible de la entrevista sin dependencias externas. Sirve para crear carpetas, preparar un ZIP y probar el contrato de generación. No reemplaza la capacidad de razonamiento de una IA: ofrece el andamiaje determinista y las preguntas esenciales.

### 3. Plantillas

Las plantillas son recursos independientes:

- `agente-minimo`: entrada sencilla para usuarios con poca experiencia.
- `agente-profesional`: mayor trazabilidad, skills, adaptadores y reglas operativas.

## Entrevista adaptativa

El flujo base es:

1. objetivo y usuario del agente;
2. tipo de agente y nivel de experiencia;
3. tareas repetibles y decisiones que debe tomar;
4. entradas, contexto y fuentes autorizadas;
5. entregables, formatos y ejemplos de éxito;
6. herramientas, destinos y permisos;
7. memoria, aprendizaje y manejo de correcciones;
8. autonomía, aprobaciones y escalamiento;
9. validación, seguridad y datos que no deben conservarse;
10. diseño sintetizado y aprobación.

La IA puede saltar, profundizar o agregar preguntas según las respuestas. Por ejemplo, un agente técnico necesita preguntar por repositorios, pruebas y despliegue; un agente de negocio necesita preguntar por políticas, tono, datos de entrada y criterios de aprobación.

## Contrato de salida

```text
paquete-agente/
├── AGENTS.md
├── README.md
├── Contexto/
├── Skills/
├── Memoria/
├── Proyectos/
├── Adaptadores/              # solo los destinos seleccionados
├── DISEÑO.md
├── ESPECIFICACION.json
└── INSTRUCCIONES-DE-INSTALACION.md
```

El paquete profesional puede añadir `CLAUDE.md`, `GEMINI.md` u otros archivos de compatibilidad cuando la entrevista confirme que son necesarios. `AGENTS.md` permanece como fuente canónica para evitar divergencias.

## Puertas de calidad

- **Antes del diseño:** no generar archivos finales.
- **Antes de generar:** obtener aprobación explícita.
- **Después de generar:** comprobar estructura, placeholders, destinos seleccionados y ausencia de secretos.
- **Antes de publicar:** ejecutar las pruebas del repositorio y revisar el diff.

