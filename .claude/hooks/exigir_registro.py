#!/usr/bin/env python3
import json, os, subprocess, sys

dados = json.load(sys.stdin)
comando = dados.get("tool_input", {}).get("command", "")
if "git commit" not in comando:
    sys.exit(0)

registro = "01_claude_code/03_registro/registro.md"
pasta = os.environ.get("CLAUDE_PROJECT_DIR", ".")
preparados = subprocess.run(
    ["git", "diff", "--cached", "--name-only"],
    capture_output=True, text=True, cwd=pasta,
).stdout.split()

if registro not in preparados:
    print("Commit bloqueado: acrescente a entrada desta etapa em "
          + registro + ", rode git add no registro num comando separado "
          "e depois faça o commit.",
          file=sys.stderr)
    sys.exit(2)
sys.exit(0)