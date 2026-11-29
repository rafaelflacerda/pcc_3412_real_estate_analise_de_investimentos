---
name: consultar-docs-ti
description: Use antes de escrever ou revisar código TI-Basic, Lua ou Python para a TI-Nspire CX II CAS, antes de afirmar como a calculadora ou o TI-Nspire Student Software se comportam, e em qualquer dúvida sobre sintaxe de comandos e funções (Define, Request, nSolve, getKey…), bibliotecas (LibPub, LibPriv, MyLib, Refresh Libraries), menus, teclas e atalhos, configurações de documento, transferência de arquivos, Script Editor, API Lua (gc, D2Editor, math.eval, apiLevel) ou módulos Python da TI.
---

# Consultar a documentação da TI-Nspire

Os 7 manuais oficiais estão convertidos em `00_documentacao_calculadora/md/`, em trechos pequenos achados por índices. Responda **com citação de manual, verbete ou seção, página e arquivo**, abrindo no máximo 3 trechos por pergunta. O que não estiver nos manuais é hipótese, nunca fato.

## Mapa

| Arquivo | Para quê |
|---|---|
| `00_documentacao_calculadora/md/INDEX.md` | Índice mestre: os 7 manuais e o índice de cada um. |
| `00_documentacao_calculadora/md/reference-guide/INDEX.md` | Verbetes (comandos, funções, operadores): verbete → arquivo → página → categoria → exemplo transcrito. No fim, os capítulos fora dos verbetes (modelos, códigos de erro, constantes, índice remissivo). |
| `00_documentacao_calculadora/md/reference-guide/ALIASES.md` | Sinônimos do próprio manual (`arccos()` → `cos⁻¹()`) e grafias de teclado (`≠` ↔ `/=`, `≤` ↔ `<=`, `≥` ↔ `>=`). |
| `00_documentacao_calculadora/md/<manual>/INDEX.md` | Uma linha por trecho: arquivo, caminho de títulos, páginas, palavras-chave. Manuais: `program-editor`, `writing-lua-scripts`, `lua-api`, `handheld-guidebook`, `student-software`, `python`. |
| `00_documentacao_calculadora/md/TOPICOS.md` | Tópicos que cruzam os manuais (bibliotecas, entrada e saída, controle de fluxo, teclas…). É rascunho: use como pista, não como lista completa. |
| `00_documentacao_calculadora/md/keymap.md` | O que cada token de tecla significa (`[ctrl]`, `[menu]`, `[catalog]`, `[home/on]`…). |

Nomes dos arquivos de verbete: título em minúsculas, sem acentos, com hífens, sem `()`. `►` vira `to-`, `⁻¹` vira `-1`, `Δ` vira `delta-`. Exemplos: `nSolve()` → `entries/nsolve.md`, `Define LibPub` → `entries/define-libpub.md`, `cos⁻¹()` → `entries/cos-1.md`, `►sin` → `entries/to-sin.md`, `& (append)` → `entries/append.md`.

## Procedimento

1. **Comportamento já confirmado no aparelho.** Antes dos manuais, faça um grep, sem distinção de maiúsculas, em `.claude/rules/`, com o nome do comando ou o assunto em inglês e em português (ex.: `requeststr|request`, `catalog|catálogo`). O que estiver confirmado ali vale mais que o manual (ver "Hierarquia").
2. **Escolha o ponto de partida:**
   - comando ou função (sintaxe, argumentos, retorno, erros, códigos de erro) → `reference-guide/INDEX.md`; se o nome não aparecer, `reference-guide/ALIASES.md`;
   - como fazer algo na calculadora (menu, tecla, configuração, pastas, transferência) → `handheld-guidebook/INDEX.md`;
   - como fazer algo no software do computador (bibliotecas, aplicativos, Notes, planilhas, Refresh Libraries) → `student-software/INDEX.md` e `program-editor/INDEX.md`;
   - Lua → `writing-lua-scripts/INDEX.md` (como criar e editar scripts) e `lua-api/INDEX.md` (a API);
   - Python → `python/INDEX.md`;
   - dúvida que cruza manuais → `TOPICOS.md`.
3. **Localize pelo índice:** `grep -i` no arquivo de índice, nunca nos trechos. Só se o índice falhar, faça `grep -ril` em `00_documentacao_calculadora/md/<manual>/` com o termo e os sinônimos do `ALIASES.md`.
4. **Abra no máximo 3 trechos.** Trecho é um arquivo de manual em `00_documentacao_calculadora/md/<manual>/`. Índices, `ALIASES.md`, `TOPICOS.md`, `keymap.md` e imagens não contam. Pode ler só a parte que interessa (grep com contexto, intervalo de linhas): cada arquivo aberto conta uma vez, mesmo com várias leituras parciais. Um verbete que remete a outro ("Operates identically to … Request") gasta mais um trecho: siga a remissão só se ela responder à pergunta. Um trecho de seção pode juntar várias seções pequenas: procure o subtítulo dentro dele. Para contexto vizinho, use os campos `anterior` e `proximo` do cabeçalho YAML, só se for preciso.
5. **Página:** é o marcador `<!-- p. N -->` mais próximo acima da linha usada. O número é o da página física do PDF (o que o leitor de PDF mostra), não o impresso na página. As remissões do próprio manual ("see page X"), os sumários e os índices remissivos usam o número impresso, que é menor. Num verbete do RG, a coluna esquerda do PDF (sintaxe e descrição) vem inteira antes da direita (notas, "Catalog >" e exemplos), então os marcadores de página podem se repetir.
6. **Exemplos:**
   - se o trecho tiver "**Exemplo (transcrito):**", use a transcrição. Convenção: uma linha por entrada da tela; o resultado vem depois de ` ⇢ `; linhas de continuação de Func/Prgm ficam recuadas; `⁻` é o sinal de negativo da TI; `·` é a multiplicação; potências com `^`; `→` é o operador de armazenar;
   - se a imagem estiver marcada "*(exemplo não transcrito)*" e o exemplo importar para a resposta, **abra a imagem** (`00_documentacao_calculadora/md/assets/…`, o caminho está no link) com a ferramenta Read e diga que leu o exemplo da imagem. Se o verbete tiver várias imagens, abra na ordem e pare na primeira que tiver o exemplo.
7. **Teclas:** traduza os tokens pelo `keymap.md` ao explicar algo ao usuário (por exemplo, `[ctrl] [menu]` = "ctrl e depois menu"; `[catalog]` = a tecla do livro).
8. **Cite** cada fato assim: `(Reference Guide, verbete nSolve(), p. 131 — 00_documentacao_calculadora/md/reference-guide/entries/nsolve.md)`. Para seções: `(Handheld Guidebook, Using the Scratchpad > Inserting Items from the Catalog, p. 22 — 00_documentacao_calculadora/md/handheld-guidebook/inserting-items-from-the-catalog.md)`.
9. **Quando a resposta não está escrita no manual** (não achou, ou só dá para deduzir), diga isso com estas palavras: "não encontrei isso na documentação" ou "isto é dedução minha, não está escrito no manual". Trate como hipótese e proponha, na resposta, um cartão de teste com o que digitar no aparelho e o resultado que confirmaria ou derrubaria a hipótese. Nunca complete de memória.

## Hierarquia das fontes

1. Comportamento confirmado no aparelho, registrado em `.claude/rules/` (exemplo: `lim` é nome reservado).
2. Manuais em `00_documentacao_calculadora/md/`.
3. Conhecimento geral: só como hipótese explícita, a testar.

Se o manual e um comportamento confirmado discordarem, siga o confirmado e avise o usuário da divergência.

## PDFs (fonte secundária)

Os PDFs dos 7 manuais estão em `00_documentacao_calculadora/pdf/`. Use-os só quando o trecho em markdown estiver incompleto ou pouco claro, e diga na resposta que a informação veio do PDF.

- Abra a página com a ferramenta Read (parâmetro `pages`) e leia a página como ela aparece. Não extraia o texto com `pdftotext`: as teclas saem trocadas (ctrl + menu vira "/ b") e, no Reference Guide, as duas colunas se misturam.
- A página a abrir é a do marcador `<!-- p. N -->` do trecho.
- Para converter um número impresso no manual ("see page X") em página do PDF, some: Reference Guide 4; Handheld Guidebook 6; Student Software 9; Lua API 16; Program Editor 3; Python 3; Writing Lua Scripts 3.

## Não faça

- Não leia `00_documentacao_calculadora/md/CONVERSION_REPORT.md`.
- Não abra um manual inteiro nem leia trechos em sequência à procura da resposta: volte ao índice.
- Não copie blocos longos dos manuais para o código: cite o arquivo e a página.

## Limites conhecidos da conversão

Estão no `CONVERSION_REPORT.md`; aqui só o que muda a leitura:
- Sobrescritos no texto corrido se perdem (`e-1/z` é e⁻¹ᐟᶻ). Nos blocos de código, os expoentes estão com `^`.
- Algumas tabelas foram rejeitadas pelo filtro e ficaram achatadas, uma célula por parágrafo (ex.: a lista de variáveis `stat.*` no verbete `stat.results`).
- Os índices remissivos (`indice-remissivo.md`) são listas longas: use-os como último recurso.