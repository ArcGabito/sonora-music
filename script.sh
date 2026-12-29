#!/bin/bash
set -euo pipefail

PROMPT="${1:-}"
if [ -z "$PROMPT" ]; then
  echo "Uso: ./script.sh \"tu instrucción\""
  exit 1
fi

# 1) Detectar Ollama
if curl -s --max-time 3 http://localhost:11434/api/tags >/dev/null 2>&1; then
  OLLAMA_URL="http://localhost:11434"
else
  WSL_HOST=$(ip route show | grep -i default | awk '{ print $3 }')
  OLLAMA_URL="http://$WSL_HOST:11434"
fi
echo "[Ollama] $OLLAMA_URL"

MODEL="qwen3.5:4b"
WORKDIR="$(pwd)"

# 2) Contexto
export AGENTS_CONTENT="$(cat AGENTS.md 2>/dev/null || echo '(sin AGENTS.md)')"
export DOCS_CONTENT="$(cat docs/*.md 2>/dev/null | head -c 8000 || true)"
export CHANGELOG_CONTENT="$(cat CHANGELOG.md 2>/dev/null | head -c 4000 || true)"
export USER_PROMPT="$PROMPT"

# 3) Construir mensajes iniciales y tools
python3 - <<'PY'
import json, os
system = f"""Eres un agente de código para el repositorio actual.
Convenciones del proyecto (AGENTS.md):
{os.environ['AGENTS_CONTENT']}

Documentación (docs/*.md):
{os.environ['DOCS_CONTENT']}

CHANGELOG actual:
{os.environ['CHANGELOG_CONTENT']}

Reglas:
- Puedes leer/escribir archivos y ejecutar comandos shell.
- Al modificar código, actualiza CHANGELOG.md (sección [Unreleased]).
- Los commits deben ser detallados (Conventional Commits).
- Para push: git push origin main
"""
messages = [
  {"role":"system","content":system},
  {"role":"user","content":os.environ['USER_PROMPT']}
]
tools = [
  {"type":"function","function":{
    "name":"read_file",
    "description":"Leer un archivo del proyecto",
    "parameters":{"type":"object","properties":{
      "path":{"type":"string","description":"Ruta relativa al proyecto"}},
      "required":["path"]}}},
  {"type":"function","function":{
    "name":"write_file",
    "description":"Escribir/sobrescribir un archivo del proyecto",
    "parameters":{"type":"object","properties":{
      "path":{"type":"string"},
      "content":{"type":"string"}},
      "required":["path","content"]}}},
  {"type":"function","function":{
    "name":"run_command",
    "description":"Ejecutar un comando shell en el proyecto (git, ls, etc.)",
    "parameters":{"type":"object","properties":{
      "cmd":{"type":"string","description":"Comando a ejecutar"}},
      "required":["cmd"]}}},
]
json.dump({"messages":messages,"tools":tools}, open(".agent_state.json","w"))
PY

# 4) Bucle agéntico
for step in $(seq 1 15); do
  echo "--- Paso $step ---"

  REQUEST=$(python3 - <<'PY'
import json, os
state = json.load(open(".agent_state.json"))
payload = {
  "model": os.environ.get("MODEL","qwen3.5:4b"),
  "messages": state["messages"],
  "tools": state["tools"],
  "stream": False
}
print(json.dumps(payload))
PY
)

  RESP=$(curl -s --max-time 300 "$OLLAMA_URL/api/chat" -H "Content-Type: application/json" -d "$REQUEST")

  # Analizar respuesta
  TOOL_CALLS=$(python3 - <<'PY' "$RESP"
import json, sys
try:
    data = json.loads(sys.argv[1])
except Exception as e:
    print("ERROR_JSON:"+str(e))
    sys.exit(0)

msg = data.get("message", {})
tc = msg.get("tool_calls") or []
# Guardar mensaje del asistente
state = json.load(open(".agent_state.json"))
state["messages"].append(msg)

if not tc:
    # Respuesta final
    print("TEXTO_FINAL:" + (msg.get("content") or ""))
else:
    print("TOOL_CALLS:" + json.dumps(tc))
json.dump(state, open(".agent_state.json","w"))
PY
)

  if [[ "$TOOL_CALLS" == TEXTO_FINAL:* ]]; then
    echo "${TOOL_CALLS#TEXTO_FINAL:}"
    break
  elif [[ "$TOOL_CALLS" == ERROR_JSON:* ]]; then
    echo "Error parseando respuesta: ${TOOL_CALLS#ERROR_JSON:}"
    break
  else
    echo "El modelo pide herramientas..."

    # Ejecutar cada tool call y agregar resultados como rol "tool"
    python3 - "$TOOL_CALLS" <<'PY'
import json, sys, subprocess, os

tc_raw = sys.argv[1]
tc = json.loads(tc_raw.split("TOOL_CALLS:",1)[1])

state = json.load(open(".agent_state.json"))

for call in tc:
    fn = call.get("function", {})
    name = fn.get("name")
    raw_args = fn.get("arguments", {})
    if isinstance(raw_args, str):
        try:
            args = json.loads(raw_args)
        except Exception:
            args = {}
    else:
        args = raw_args

    print(f"  -> {name}({args})")

    if name == "read_file":
        p = args.get("path")
        try:
            content = open(p, "r", encoding="utf-8", errors="replace").read()
        except Exception as e:
            content = f"ERROR al leer {p}: {e}"
        result = content[:12000]

    elif name == "write_file":
        p = args.get("path")
        content = args.get("content","")
        try:
            os.makedirs(os.path.dirname(p) or ".", exist_ok=True)
            open(p,"w",encoding="utf-8").write(content)
            result = f"Archivo escrito: {p} ({len(content)} bytes)"
        except Exception as e:
            result = f"ERROR al escribir {p}: {e}"

    elif name == "run_command":
        cmd = args.get("cmd","")
        print(f"     $ {cmd}")
        try:
            r = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=120)
            result = f"STDOUT:\n{r.stdout}\nSTDERR:\n{r.stderr}\nEXIT:{r.returncode}"
        except Exception as e:
            result = f"ERROR ejecutando comando: {e}"
    else:
        result = f"Herramienta desconocida: {name}"

    # Añadir resultado como mensaje tool
    state["messages"].append({
      "role":"tool",
      "name": name,
      "content": result
    })

json.dump(state, open(".agent_state.json","w"))
PY
  fi
done

echo "--- Fin ---"