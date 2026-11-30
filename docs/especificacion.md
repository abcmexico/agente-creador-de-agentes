# Especificación inicial

## Producto

**Nombre visible:** Agente creador de Agentes  
**Repositorio:** `abcmexico/agente-creador-de-agentes`  
**Idioma principal:** español  
**Visibilidad:** público

## Decisiones confirmadas

- El usuario principal puede ser cualquier persona.
- El creador produce todo lo necesario: carpeta descargable, archivos Markdown y material para configurar el agente en una plataforma.
- Puede diseñar agentes de negocio, agentes técnicos o ambos, según la necesidad.
- El primer agente construido con este sistema es el propio creador de agentes.
- La entrevista es abierta y adaptativa, no un formulario rígido.
- El creador propone un diseño y espera aprobación antes de generar el paquete.
- Se ofrecen plantillas mínima y profesional.
- El idioma de interfaz y documentación es español.
- Los destinos iniciales son carpeta local, Google Drive y OneDrive. La arquitectura también contempla ChatGPT/Codex, Claude, Gemini/Antigravity y Telegram para conservar portabilidad.

## Resultado esperado

Una ejecución aprobada debe producir:

1. una especificación legible del agente;
2. `AGENTS.md` como contrato operativo;
3. carpetas de contexto, skills, memoria y proyectos;
4. adaptadores solo para los destinos elegidos;
5. instrucciones de instalación y uso;
6. una carpeta lista para descargar y un archivo ZIP;
7. un resumen de validaciones y decisiones pendientes.

## Límites de seguridad

- Nunca pedir ni almacenar contraseñas, tokens o claves API en el paquete.
- No conectar cuentas ni publicar contenido sin autorización explícita.
- No prometer que un destino soporta escritura automática si no se ha verificado.
- Los archivos generados deben dejar visibles sus supuestos y pendientes.

