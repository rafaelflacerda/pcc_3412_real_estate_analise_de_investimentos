---
paths:
  - "src/tibasic/**"
  - "build/paste/**"
  - "tools/check_tibasic.py"
  - "tools/build_paste.py"
---

# Regras TI-Basic (TI-Nspire CX II CAS)

Tudo aqui veio de erros reais ou de testes confirmados no aparelho.

## Nomes

- Nunca use nomes de comandos ou funções do sistema. Dois já causaram erro: `lim` (abreviação de limite) e `d` (derivada). Os sintomas são "Syntax" ou "Missing )" no lugar errado.
- Variáveis locais em programas longos: nomes descritivos de 4 ou mais letras (`iadot`, `dadot`, `gijus`).
- Nomes: no máximo 16 caracteres, começam com letra, sem `_` (na CAS, `_` indica unidade) e sem acentos. Maiúsculas e minúsculas são o mesmo nome.
- Antes de adotar um nome novo, procure-o em `docs/md/reference-guide/INDEX.md` (índice de verbetes do Reference Guide) e em `tools/reservados_extra.txt` (nomes reservados que não saem do índice, como `lim`, `d` e `pi`). Se existir, troque. O verificador acusa isso como V04.

## Formato de colagem (`build/paste/`)

- Uma definição por linha, comandos separados por `:`, sem quebra de linha interna.
- Sem comentários `©`: um comentário vai até o fim da linha e engole o resto do programa.
- Sem `:` dentro de strings (troque por " -"). Strings sem acentos.
- Blocos em linha:
  - `If c Then:...:Else:...:EndIf`
  - `While c:...:EndWhile`
  - `Func:Local a,b:...:Return x:EndFunc`
  - `Prgm:Local ...:...:EndPrgm`
- Atribuição com `:=`. Os símbolos `≥ ≤ ≠ π` colam bem (validado).
- Código novo pode usar os atalhos em ASCII `>=`, `<=`, `/=` e `pi` (Reference Guide, p. 259), por decisão do arquiteto. Eles foram validados na colagem no Student Software em 2026-11-23 (função `tstasc`) e ainda faltam no aparelho. Os símbolos `≥ ≤ ≠ π` continuam aceitos, e o legado não muda.
- A colagem a partir dos arquivos de `build/paste/` (abrir o arquivo, copiar tudo, colar na linha de entrada da Calculator) foi validada no Student Software em 2026-11-23, com `01_ang`, `12_dcom` e `17_trecho`. Falta testar no aparelho.
- A maior linha já colada com sucesso é a do `trecho`, com 3.325 caracteres. A contagem antiga, de 3.334, era em bytes UTF-8 (3.333 bytes, mais a quebra de linha), porque `≥ ≤ ≠` ocupam 3 bytes cada. O limite do V09 é em caracteres. Acima de 4.000, avise e proponha dividir.

## Semântica

- Funções (`Func`) devolvem valor e podem ser usadas na Calculator, em planilhas, em Notes e pelo Lua (`math.eval`). Não podem usar `Request`, `RequestStr` nem `Text`, e não podem guardar valores em variáveis globais.
- Programas (`Prgm`) podem usar `Request`, `Text` e `Disp` e guardar valores globais, mas não devolvem valor.
- Toda variável local precisa receber um valor antes de ser usada.
- Dentro da biblioteca, um objeto chama outro pelo nome curto (validado: `sm` chama `ang`).
- Trigonometria à prova de modo de ângulo: use o fator `arccos(-1)/π`, como em `ang`, `sm` e `rh`.
- `nSolve(eq, var=chute, inf, sup)` com variável local funciona (validado em `lamina`). Cada chamada custa tempo no aparelho: não recalcule a mesma lâmina mais de uma vez.
- `approx(List1)` devolve a lista em decimais (Reference Guide, p. 17). A `tr()` usa isso no `Return`. Validado no Student Software em 2026-11-24 (cartão da tarefa 03); falta o aparelho.
- A maior `Func` já colada com sucesso é a `tr`, com 51 variáveis locais num único `Local` (validado no Student Software em 2026-11-24; falta o aparelho).
- Uma função de biblioteca que devolve lista, usada na célula de fórmula de uma coluna de Lists & Spreadsheet (`=esg\tr(...)`), preenche a coluna com os elementos da lista. É a hipótese H1 da spec 02, validada no Student Software em 2026-11-24 (36 linhas); falta o aparelho.

## Testes

- Não há emulador confiável da CX II no Mac (o Firebird não roda o sistema da CX II sem um dump completo do aparelho). Todo teste final é feito pelo usuário, no Student Software ou no aparelho, a partir do cartão de teste.

## Unidades na interface

- Vazões em L/s, diâmetros em mm, cotas e comprimentos em m, taxas em L/(s·km).
- O núcleo hidráulico (`sm`, `rh`, `qman`, `lamina`) trabalha em SI (m³/s, m).

## Formato do fonte (`src/tibasic/nome.tib`)

- Um objeto por arquivo, direto em `src/tibasic/`. O nome do arquivo é o nome do objeto em minúsculas, mais `.tib`. UTF-8 sem BOM, quebras de linha LF.
- Comentário: linha cujo primeiro caractere não branco é `©`. Só existe comentário de linha inteira. Comentários podem ter acentos.
- Cabeçalho obrigatório antes da primeira linha de código, com quatro linhas de comentário: `© nome:`, `© tipo:`, `© params:` (com unidades; "nenhum" se não houver) e `© spec:`.
- Linhas de código: um comando por linha, com indentação livre. A primeira linha de código começa com `Define LibPub `. Há quatro tipos:
  - Expressão: uma linha só, `Define LibPub nome(args)=expressão`;
  - Variável: uma linha só, `Define LibPub nome=valor`;
  - Func: da linha `Define LibPub nome(args)=Func` até a linha `EndFunc`;
  - Prgm: da linha `Define LibPub nome(args)=Prgm` até a linha `EndPrgm`.
- Todo objeto tem uma linha em `src/tibasic/ordem.txt`, depois dos objetos que ele chama.

## Regra de geração da linha de colagem

A linha de colagem sai do fonte assim, e de nenhuma outra forma:

1. descartar as linhas de comentário e as linhas em branco;
2. remover os espaços e tabulações do início e do fim de cada linha restante;
3. juntar as linhas com `:`.

O interior de cada linha não é alterado. A função é `linha_colagem()` em `tools/check_tibasic.py`, usada pelo verificador e pelo gerador (`tools/build_paste.py`).

## O verificador (`tools/check_tibasic.py`)

Uso: `uv run python tools/check_tibasic.py <arquivo.tib ou pasta>`. Cada erro sai como `arquivo:linha: [Vnn] motivo`. O código de saída é 1 se houver erro e 0 se não houver. O hook roda o verificador a cada edição de `.tib`.

"Nome declarado" é qualquer um destes:

- o nome do objeto;
- os parâmetros;
- os nomes depois de `Local`;
- o nome à esquerda de `:=`;
- o 2º argumento e, se houver, o 4º de `Request` e de `RequestStr`. A forma `Request promptString, func(args)` (Reference Guide, p. 154), em que o 2º argumento define uma função, continua sendo erro (V05) por decisão do arquiteto, porque a biblioteca não a usa;
- a variável de `For`.

| Código | O que acusa |
|---|---|
| V01 | Parênteses, colchetes ou chaves desbalanceados numa linha, fora de strings |
| V02 | Número ímpar de aspas duplas numa linha |
| V03 | Bloco não pareado ou mal aninhado (`If … Then`/`EndIf`, `While`, `For`, `Loop`, `Try`, `Func`, `Prgm`); `Else` fora de `If` ou de `Try`; `ElseIf` fora de `If`; `If` sem `Then` |
| V04 | Nome declarado que está na lista de nomes reservados (`INDEX.md` + `tools/reservados_extra.txt`) |
| V05 | Nome declarado com mais de 16 caracteres, ou que não seja letra ASCII seguida de letras e dígitos ASCII |
| V06 | `:` dentro de string |
| V07 | `©` fora do início de uma linha de comentário |
| V08 | Caractere não permitido numa linha de código: fora de strings, só ASCII imprimível e `≥ ≤ ≠ π`; dentro de strings, só ASCII imprimível. `√` e `→` são erro até serem validados na colagem |
| V09 | Linha de colagem com mais de 4.000 caracteres |
| V10 | `:` fora de string que não faça parte de `:=` (mais de um comando na mesma linha do fonte) |
| V11 | Estrutura do arquivo: cabeçalho ausente ou incompleto; primeira linha de código sem `Define LibPub `; nome do objeto diferente do nome do arquivo; tipo inválido; BOM, CR/CRLF ou arquivo fora de UTF-8 |
| V12 | `Request`, `RequestStr` ou `Text` dentro de `Func` |

O verificador não checa a recomendação de nomes com 4 ou mais letras nem a regra "toda variável local recebe valor antes de ser usada".
