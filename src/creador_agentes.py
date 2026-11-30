"""CLI sin dependencias para entrevistar y generar paquetes de agentes."""

from __future__ import annotations

import argparse
import json
import re
import shutil
import sys
from datetime import date
from pathlib import Path
from typing import Iterable


ROOT = Path(__file__).resolve().parents[1]
TEMPLATES = ROOT / "plantillas"
OUTPUTS = ROOT / "salidas"


def slugify(value: str) -> str:
    """Convierte un nombre en un identificador seguro para carpetas."""
    normalized = value.strip().lower()
    normalized = re.sub(r"[^a-z0-9áéíóúüñ]+", "-", normalized, flags=re.IGNORECASE)
    normalized = normalized.strip("-")
    return normalized or "agente-sin-nombre"


def split_values(value: str) -> list[str]:
    """Acepta listas separadas por coma, punto y coma o salto visual."""
    return [item.strip() for item in re.split(r"[,;]", value) if item.strip()]


def ask(question: str, default: str = "") -> str:
    suffix = f" [{default}]" if default else ""
    answer = input(f"{question}{suffix}: ").strip()
    return answer or default


def collect_answers() -> dict:
    print("\n=== Agente creador de Agentes ===")
    print("Responde con tus propias palabras. La aprobación llegará después del diseño.\n")
    name = ask("¿Cómo quieres llamar al agente")
    objective = ask("¿Qué objetivo concreto debe lograr")
    audience = ask("¿Quién lo utilizará y a quién atenderá", "la persona que lo solicite")
    agent_type = ask("¿Será de negocio, técnico o híbrido", "híbrido")
    tasks = split_values(ask("¿Qué tareas repetibles debe realizar, separadas por comas"))
    inputs = split_values(ask("¿Qué entradas o información recibirá, separadas por comas"))
    outputs = split_values(ask("¿Qué entregables y formatos debe producir, separados por comas"))
    destinations = split_values(
        ask(
            "¿Dónde debe funcionar (local, Google Drive, OneDrive, ChatGPT/Codex, Claude, Gemini/Antigravity, Telegram)",
            "carpeta local",
        )
    )
    autonomy = ask("¿Qué acciones requieren aprobación humana", "publicar, enviar, borrar o modificar permisos")
    memory = ask("¿Qué debe recordar y cómo se deben aprobar los aprendizajes", "correcciones y decisiones confirmadas")
    validation = ask("¿Cómo sabremos que el resultado es correcto", "lista de comprobación y revisión humana")
    sensitive = ask("¿Qué datos no debe guardar ni exponer", "credenciales y datos sensibles innecesarios")
    experience = ask("¿Qué nivel de plantilla necesita la persona", "mínima")

    if any("telegram" in item.lower() for item in destinations):
        print("\nSe detectó Telegram: se añadirá una pregunta de autorización y seguridad del bot.")
        telegram_rules = ask("¿Quiénes podrán usar el bot y qué acciones estarán prohibidas", "solo usuarios autorizados; sin acciones irreversibles")
    else:
        telegram_rules = "No aplica"

    return {
        "nombre": name,
        "slug": slugify(name),
        "objetivo": objective,
        "audiencia": audience,
        "tipo": agent_type,
        "tareas": tasks,
        "entradas": inputs,
        "salidas": outputs,
        "destinos": destinations,
        "autonomia": autonomy,
        "memoria": memory,
        "validacion": validation,
        "datos_sensibles": sensitive,
        "nivel_plantilla": experience,
        "reglas_telegram": telegram_rules,
        "fecha": date.today().isoformat(),
    }


def demo_answers() -> dict:
    return {
        "nombre": "Agente creador de Agentes",
        "slug": "agente-creador-de-agentes-demo",
        "objetivo": "entrevistar y diseñar agentes reutilizables",
        "audiencia": "cualquier persona",
        "tipo": "híbrido",
        "tareas": ["entrevistar", "diseñar", "generar paquete", "validar"],
        "entradas": ["necesidad del usuario", "destinos", "criterios de éxito"],
        "salidas": ["diseño en Markdown", "carpeta", "ZIP"],
        "destinos": ["carpeta local", "Google Drive", "OneDrive"],
        "autonomia": "generar solo después de aprobación explícita",
        "memoria": "decisiones y correcciones confirmadas",
        "validacion": "pruebas estructurales y revisión humana",
        "datos_sensibles": "contraseñas, tokens y claves API",
        "nivel_plantilla": "profesional",
        "reglas_telegram": "No aplica",
        "fecha": date.today().isoformat(),
    }


def design_markdown(data: dict) -> str:
    def bullets(values: Iterable[str]) -> str:
        return "\n".join(f"- {value}" for value in values) or "- Por definir"

    return f"""# Diseño: {data['nombre']}

**Fecha:** {data['fecha']}  
**Estado:** pendiente de aprobación  
**Plantilla:** {data['nivel_plantilla']}

## Propósito

{data['objetivo']}

## Usuario y alcance

- Audiencia: {data['audiencia']}
- Tipo: {data['tipo']}

## Tareas

{bullets(data['tareas'])}

## Entradas

{bullets(data['entradas'])}

## Entregables

{bullets(data['salidas'])}

## Destinos

{bullets(data['destinos'])}

## Autonomía y aprobación

{data['autonomia']}

## Memoria

{data['memoria']}

## Validación

{data['validacion']}

## Seguridad

No debe guardar ni exponer: {data['datos_sensibles']}

## Pregunta condicional

Reglas adicionales de Telegram: {data['reglas_telegram']}

## Archivos que se generarán

- `AGENTS.md`
- `README.md`
- `Contexto/`
- `Skills/`
- `Memoria/`
- `Proyectos/`
- `Adaptadores/` según los destinos confirmados
- `ESPECIFICACION.json`
- `INSTRUCCIONES-DE-INSTALACION.md`

**¿Apruebas este diseño para generar el paquete?**
"""


def replace_placeholders(root: Path, data: dict) -> None:
    replacements = {
        "{{NOMBRE_AGENTE}}": data["nombre"],
        "{{ROL_AGENTE}}": f"agente {data['tipo']}",
        "{{OBJETIVO_AGENTE}}": data["objetivo"],
        "{{FORMATO_SALIDA}}": ", ".join(data["salidas"]) or "el formato acordado",
        "{{TIPO_AGENTE}}": data["tipo"],
        "{{AUDIENCIA}}": data["audiencia"],
    }
    for path in root.rglob("*"):
        if not path.is_file() or path.suffix.lower() not in {".md", ".txt", ".json", ".yaml", ".yml"}:
            continue
        text = path.read_text(encoding="utf-8")
        for old, new in replacements.items():
            text = text.replace(old, new)
        path.write_text(text, encoding="utf-8")


def adapter_matches(folder: str, destinations: list[str]) -> bool:
    aliases = {
        "carpeta-local": ("local", "carpeta"),
        "google-drive": ("google", "drive"),
        "one-drive": ("one drive", "onedrive"),
        "chatgpt-codex": ("chatgpt", "codex"),
        "claude": ("claude",),
        "gemini-antigravity": ("gemini", "antigravity"),
        "telegram": ("telegram",),
    }
    wanted = " ".join(destinations).lower()
    return any(alias in wanted for alias in aliases.get(folder, ()))


def prune_adapters(destination: Path, destinations: list[str]) -> None:
    adapters = destination / "Adaptadores"
    if not adapters.exists():
        return
    for folder in adapters.iterdir():
        if folder.is_dir() and not adapter_matches(folder.name, destinations):
            shutil.rmtree(folder)


def installation_markdown(data: dict) -> str:
    destinations = "\n".join(f"- {item}" for item in data["destinos"])
    return f"""# Instalación de {data['nombre']}

## Destinos confirmados

{destinations}

## Pasos

1. Conserva la carpeta completa y no renombres `AGENTS.md`.
2. Conecta la carpeta o proyecto desde el destino elegido.
3. Verifica qué archivos puede leer y modificar la herramienta.
4. No introduzcas credenciales en esta carpeta.
5. Ejecuta una tarea pequeña de prueba.
6. Valida el resultado antes de ampliar permisos o automatizar envíos.

La configuración externa y cualquier credencial deben gestionarse fuera del paquete.
"""


def generate_package(data: dict, template_name: str, force: bool = False) -> Path:
    template = TEMPLATES / ("agente-profesional" if "prof" in template_name.lower() else "agente-minimo")
    destination = OUTPUTS / data["slug"]
    if destination.exists():
        if not force:
            raise FileExistsError(f"Ya existe {destination}. Usa --forzar para reemplazarlo.")
        shutil.rmtree(destination)
    OUTPUTS.mkdir(parents=True, exist_ok=True)
    shutil.copytree(template, destination)
    replace_placeholders(destination, data)
    prune_adapters(destination, data["destinos"])
    (destination / "DISEÑO.md").write_text(design_markdown(data), encoding="utf-8")
    (destination / "ESPECIFICACION.json").write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    (destination / "INSTRUCCIONES-DE-INSTALACION.md").write_text(installation_markdown(data), encoding="utf-8")
    archive = shutil.make_archive(str(destination), "zip", root_dir=destination.parent, base_dir=destination.name)
    print(f"\nPaquete generado: {destination}")
    print(f"ZIP generado: {archive}")
    return destination


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Entrevista y generación de agentes reutilizables")
    parser.add_argument("--demo", action="store_true", help="usa respuestas de demostración")
    parser.add_argument("--aprobar", action="store_true", help="aprueba automáticamente solo para pruebas")
    parser.add_argument("--forzar", action="store_true", help="reemplaza una salida existente")
    args = parser.parse_args(argv)

    data = demo_answers() if args.demo else collect_answers()
    design = design_markdown(data)
    print("\n" + design)
    approved = args.aprobar or ask("Escribe 'APROBAR' para continuar", "NO").upper() == "APROBAR"
    if not approved:
        print("\nNo se generó ningún paquete. El diseño queda como propuesta en la conversación.")
        return 0
    try:
        generate_package(data, data["nivel_plantilla"], force=args.forzar)
    except FileExistsError as exc:
        print(f"Error: {exc}", file=sys.stderr)
        return 2
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

