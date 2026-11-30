# Instrucciones del repositorio

Este repositorio contiene el proyecto **Agente creador de Agentes**. Su propósito es diseñar agentes reutilizables a partir de una entrevista adaptativa y ofrecer plantillas que puedan trasladarse entre distintas herramientas de IA.

## Reglas de trabajo

1. Lee `docs/especificacion.md` y `docs/arquitectura.md` antes de modificar el diseño.
2. Conserva el español como idioma principal de la documentación y de las interfaces.
3. No inventes capacidades de una plataforma. Si un destino requiere configuración externa, documenta el paso y pide confirmación.
4. El creador debe presentar un diseño antes de escribir la solución final. La aprobación explícita es una puerta de calidad obligatoria.
5. Si faltan datos, pregunta; no rellenes decisiones críticas con suposiciones silenciosas.
6. Todo cambio funcional debe tener una prueba o una validación reproducible.
7. No guardes tokens, contraseñas, datos personales ni credenciales en el repositorio.

## Componentes principales

- `agente-creador/`: instrucciones portables para usar el creador dentro de una IA.
- `src/creador_agentes.py`: CLI ejecutable que realiza la entrevista y genera un paquete.
- `plantillas/`: plantilla mínima y plantilla profesional.
- `docs/`: alcance, arquitectura y guía de uso.
- `tests/`: pruebas de la CLI.

## Validación mínima

```powershell
python -m py_compile src/creador_agentes.py
python -m unittest discover -s tests -v
```

Antes de publicar, verifica que el paquete generado incluya únicamente los destinos seleccionados y que ningún archivo contenga secretos.

