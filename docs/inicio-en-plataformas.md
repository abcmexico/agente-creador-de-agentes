# Cómo iniciar el creador en cada plataforma

El repositorio contiene dos formas de usar el creador: las instrucciones portables de `agente-creador/` y la CLI de `src/creador_agentes.py`. Ninguna de las plataformas se configura automáticamente ni recibe credenciales.

## Codex

1. Abre este repositorio como carpeta o espacio de trabajo.
2. Pide explícitamente:

   > Lee y sigue `agente-creador/AGENTS.md`. Quiero crear un agente nuevo. Inicia la entrevista adaptativa, presenta el diseño y espera mi aprobación antes de generar archivos.

3. Cuando el diseño sea aprobado, trabaja sobre la carpeta de salida que el creador indique.

Si abres directamente un agente generado, usa su `AGENTS.md` como contrato operativo.

## Claude

1. Abre o conecta la carpeta `agente-creador` en Claude o Claude Code.
2. Claude Code puede usar el puente `agente-creador/CLAUDE.md`, que remite al contrato canónico `AGENTS.md`.
3. Inicia con:

   > Lee y sigue `AGENTS.md`. Entrevístame para diseñar un agente y no generes el paquete hasta que apruebe el diseño.

## Gemini o Antigravity

1. Abre la carpeta `agente-creador` como espacio de trabajo.
2. Usa el puente `GEMINI.md` o indica directamente que debe leer `AGENTS.md`.
3. Pide iniciar la entrevista adaptativa y conservar la aprobación antes de generar.

## CLI local

Desde la raíz del repositorio:

```powershell
python src/creador_agentes.py
```

Para comprobar el flujo sin responder preguntas:

```powershell
python src/creador_agentes.py --demo --aprobar
```

## Google Drive y OneDrive

Úsalos como ubicación de almacenamiento o sincronización de la carpeta generada. Después conecta esa carpeta a la IA que utilizarás y pídele que lea su `AGENTS.md`. No guardes tokens ni contraseñas dentro de la carpeta.

## Regla común

En cualquier plataforma, el flujo correcto es:

```text
leer AGENTS.md → entrevistar → presentar diseño → aprobar → generar → validar
```

