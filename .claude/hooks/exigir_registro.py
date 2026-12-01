#!/usr/bin/env python3
import json, os, subprocess, sys

dados = json.load(sys.stdin)
comando = dados.get("tool_input", {}).get("command", "")
if "git commit" not in comando:
    sys.exit(0)

registro = "01_claude_code/03_registro/registro.md"
pasta = os.environ.get("CLAUDE_PROJECT_DIR", ".")


def git(*args):
    return subprocess.run(
        ["git", *args], capture_output=True, text=True, cwd=pasta,
    ).stdout


preparados = git("diff", "--cached", "--name-only").splitlines()

if registro not in preparados:
    print("Commit bloqueado: acrescente a entrada desta etapa em "
          + registro + ", rode git add no registro num comando separado "
          "e depois faça o commit.",
          file=sys.stderr)
    sys.exit(2)

diferenca = git("diff", "--cached", "-U0", "--", registro)
removidas = [linha for linha in diferenca.splitlines()
             if linha.startswith("-") and not linha.startswith("---")]

if removidas:
    print("Commit bloqueado: o registro só aceita entradas novas. "
          "Estas linhas de entradas anteriores foram apagadas ou alteradas:",
          file=sys.stderr)
    for linha in removidas[:5]:
        print("  " + linha[1:], file=sys.stderr)
    sys.exit(2)
sys.exit(0)