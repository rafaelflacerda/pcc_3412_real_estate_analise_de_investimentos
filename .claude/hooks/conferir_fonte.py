#!/usr/bin/env python3
import json, os, re, sys

PASTA_FONTES = "01_claude_code/02_scripts_lua/"
INDICE = "00_documentacao_calculadora/md/reference-guide/INDEX.md"
RESERVADOS_EXTRAS = {"lim", "d", "pi"}
LIMITE_LINHA = 4000
LIMITE_NOME = 15

try:
    dados = json.load(sys.stdin)
except ValueError:
    sys.exit(0)
arquivo = dados.get("tool_input", {}).get("file_path", "")
if PASTA_FONTES not in arquivo or not arquivo.endswith((".tib", ".lua")):
    sys.exit(0)

with open(arquivo, "rb") as f:
    conteudo = f.read()

problemas = []


def nomes_do_indice():
    pasta = os.environ.get("CLAUDE_PROJECT_DIR", ".")
    caminho = os.path.join(pasta, INDICE)
    if not os.path.exists(caminho):
        problemas.append("ERRO: não encontrei " + caminho
                         + " para conferir os nomes reservados.")
        return set()
    nomes = set()
    with open(caminho, encoding="utf-8") as f:
        for linha in f:
            if "entries/" not in linha:
                continue
            celula = linha.split("|")[1].strip()
            if celula.endswith("()"):
                celula = celula[:-2]
            nomes.add(celula.lower())
    return nomes


def conferir_tib():
    try:
        texto = conteudo.decode("utf-8")
    except UnicodeDecodeError:
        problemas.append("ERRO: o arquivo não está em UTF-8.")
        return
    reservados = nomes_do_indice() | RESERVADOS_EXTRAS
    for numero, linha in enumerate(texto.splitlines(), start=1):
        if not linha.strip():
            continue
        if not linha.startswith("Define "):
            problemas.append(f"ERRO linha {numero}: não começa com Define.")
        if "\u00a9" in linha:
            problemas.append(f"ERRO linha {numero}: tem comentário ©.")
        for texto_entre_aspas in re.findall(r'"[^"]*"', linha):
            if ":" in texto_entre_aspas:
                problemas.append(f"ERRO linha {numero}: ':' dentro de string "
                                 + texto_entre_aspas + ".")
        achado = re.match(r"Define\s+(?:LibPub\s+|LibPriv\s+)?([^\s(=]+)", linha)
        if achado:
            nome = achado.group(1)
            if len(nome) > LIMITE_NOME:
                problemas.append(f"ERRO linha {numero}: nome {nome} tem "
                                 f"{len(nome)} caracteres (máximo {LIMITE_NOME}).")
            if not nome[0].isalpha():
                problemas.append(f"ERRO linha {numero}: nome {nome} não "
                                 "começa com letra.")
            if nome.startswith("_") or nome.endswith("_"):
                problemas.append(f"ERRO linha {numero}: nome {nome} tem _ "
                                 "no começo ou no fim.")
            if nome.lower() in reservados:
                problemas.append(f"ERRO linha {numero}: nome {nome} é "
                                 "reservado (INDEX.md do Reference Guide "
                                 "ou lim, d, pi).")
        if len(linha) > LIMITE_LINHA:
            problemas.append(f"AVISO linha {numero}: {len(linha)} caracteres "
                             f"(acima de {LIMITE_LINHA}); proponha dividir "
                             "a função.")


def argumentos_no_nivel_zero(texto, inicio):
    profundidade = 0
    virgulas = 0
    for caractere in texto[inicio:]:
        if caractere in "([{":
            profundidade += 1
        elif caractere in ")]}":
            if profundidade == 0:
                return virgulas + 1
            profundidade -= 1
        elif caractere == "," and profundidade == 0:
            virgulas += 1
    return virgulas + 1


def conferir_lua():
    if conteudo.startswith(b"\xef\xbb\xbf"):
        problemas.append("ERRO: o arquivo começa com BOM.")
    if b"\r" in conteudo:
        problemas.append("ERRO: há final de linha CR (use só LF).")
    texto = conteudo.decode("utf-8", errors="replace")
    linhas = texto.split("\n")
    for numero, linha in enumerate(linhas, start=1):
        if any(ord(c) > 127 for c in linha):
            problemas.append(f"ERRO linha {numero}: caractere fora do ASCII.")
        if "\t" in linha:
            problemas.append(f"ERRO linha {numero}: tem tabulação.")
    if not linhas[0].lstrip("\ufeff").startswith("platform.apiLevel"):
        problemas.append("ERRO linha 1: não começa com platform.apiLevel.")
    for achado in re.finditer(r"setColorRGB\s*\(", texto):
        quantidade = argumentos_no_nivel_zero(texto, achado.end())
        if quantidade != 3:
            numero = texto.count("\n", 0, achado.start()) + 1
            problemas.append(f"ERRO linha {numero}: setColorRGB com "
                             f"{quantidade} argumento(s) (use 3: r, g, b).")


if arquivo.endswith(".tib"):
    conferir_tib()
else:
    conferir_lua()

if problemas:
    print("conferir_fonte: " + os.path.basename(arquivo), file=sys.stderr)
    for problema in problemas[:20]:
        print("  " + problema, file=sys.stderr)
    if len(problemas) > 20:
        print(f"  ... e mais {len(problemas) - 20}.", file=sys.stderr)
    sys.exit(2)
sys.exit(0)