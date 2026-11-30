#!/usr/bin/env bash
set -euo pipefail

REPOSITORIO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DESTINO="${1:-$HOME/AgenteCreadorDeAgentes}"

estado() {
  printf '[Agente creador] %s\n' "$1"
}

command -v python3 >/dev/null 2>&1 || {
  echo 'Python 3 no está disponible en PATH. Instala Python 3.10 o posterior.' >&2
  exit 1
}

for elemento in AGENTS.md README.md agente-creador docs plantillas src tests; do
  test -e "$REPOSITORIO/$elemento" || {
    echo "No se encontró '$elemento'. Ejecuta este instalador desde la raíz del repositorio." >&2
    exit 1
  }
done

estado "Creando la carpeta de destino: $DESTINO"
mkdir -p "$DESTINO"

for elemento in AGENTS.md README.md agente-creador docs plantillas src tests .gitignore .github; do
  if test -e "$REPOSITORIO/$elemento"; then
    estado "Copiando $elemento"
    cp -R "$REPOSITORIO/$elemento" "$DESTINO/"
  fi
done

mkdir -p "$DESTINO/salidas"

cat > "$DESTINO/agente-creador" <<'LAUNCHER'
#!/usr/bin/env bash
set -euo pipefail
RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if test -x "$RAIZ/.venv/bin/python"; then
  PYTHON="$RAIZ/.venv/bin/python"
else
  PYTHON=python3
fi
exec "$PYTHON" "$RAIZ/src/creador_agentes.py" "$@"
LAUNCHER
chmod +x "$DESTINO/agente-creador"

estado 'Comprobando la instalación...'
python3 -m py_compile "$DESTINO/src/creador_agentes.py"

printf '\nInstalación completada.\n'
printf 'Carpeta: %s\n' "$DESTINO"
printf 'Ejecuta: %s\n' "$DESTINO/agente-creador"

