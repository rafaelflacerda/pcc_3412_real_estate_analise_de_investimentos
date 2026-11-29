# Relatório da conversão dos manuais (tarefa 01)

Estado: **tarefa 01 concluída** em 2026-11-23 (fases 1 a 5). A skill `consultar-docs-ti` foi aprovada. Próxima: tarefa 02.

## Relatório final da tarefa 01 (fase 5), 2026-11-23

**Resultado:** os 7 manuais da TI-Nspire estão convertidos em 769 trechos markdown com índices, em `docs/md/`. A skill `consultar-docs-ti` foi validada: as 13 perguntas de controle foram respondidas numa sessão nova, com citação correta e no máximo 2 trechos por pergunta. As seções abaixo desta trazem o detalhe de cada fase, na ordem inversa (a mais recente em cima).

### Métricas finais

| Manual | Páginas | Trechos | A1 páginas sem marcador | A1 links quebrados | A2 razão de palavras | A2 páginas fora de 0,97–1,05 | A3 glifos = trocas | A4 imagens citadas | Exemplos e códigos transcritos | Tabelas aceitas / regiões |
|---|---|---|---|---|---|---|---|---|---|---|
| Reference Guide | 290 | 441 | 0 | 0 | 0,9971 | 4 | 354 = 354 | 704 | 87 | 85 / 219 |
| Program Editor Guidebook | 32 | 13 | 0 | 0 | 1,0004 | 0 | 62 = 62 | 64 | 39 | 3 / 4 |
| Writing Lua Scripts Guide | 10 | 9 | 0 | 0 | 1,0015 | 0 | — | 20 | — (código é texto) | 3 / 4 |
| Lua Scripting API Reference Guide | 144 | 58 | 0 | 0 | 1,0007 | 2 | — | 35 | — (código é texto) | 271 / 287 |
| Handheld Guidebook | 107 | 45 | 0 | 0 | 0,9991 | 2 | 851 = 851 | 138 | — | 14 / 20 |
| Student Software Guidebook | 481 | 183 | 0 | 0 | 0,9995 | 2 | 708 = 708 | 695 | — | 44 / 68 |
| Python Programming Guidebook | 60 | 20 | 0 | 0 | 1,0004 | 0 | 60 = 60 | 41 | 26 | 56 / 62 |

- **A1b:**
  - 1 trecho acima de 25 KB: o índice remissivo do RG, que não tem título interno para dividir;
  - 237 abaixo de 1 KB: 230 são verbetes curtos ou de alias do RG, pela regra "um arquivo por verbete"; os outros são capa e sumário ou seções curtas sem vizinha para juntar.
- **A2:** as 12 páginas fora da faixa têm o motivo na seção "Fase 3":
  - artefatos da contagem (letras de tecla, `x̄1`, número romano);
  - um rodapé que o Docling rotulou como texto;
  - junções de palavras do próprio Docling.
- **A5:** as 13 frases de controle foram achadas por grep (`tools/convert/a5.py`).
- **A6:** conferência visual de 10 páginas sorteadas e das 5 do piloto.
- **A7:** todo o conteúdo vem do PDF.
  - As transcrições estão marcadas "Exemplo (transcrito)" e foram feitas olhando cada imagem.
  - Os trechos ilegíveis estão marcados `[ilegível]` (1 caso) ou `[cortado na imagem]`.
  - As notas do gerador ficam entre parênteses e em itálico, como "(página sem texto…)" e "(exemplo não transcrito)".
- **Determinismo:** o RG inteiro saiu idêntico byte a byte em 2 execuções sem tabelas e em 3 com tabelas. O Program Editor também saiu idêntico entre processos (tarefa 00 × fase 3).
- **Testes:** 33 passando (`uv run pytest -q`).

### Validação da skill `consultar-docs-ti`

- 13 de 13 perguntas respondidas com citação correta (manual, seção ou verbete, página e arquivo): dez com 1 trecho e três com 2.
- Antes dos manuais, a sessão consultou `.claude/rules/` e o `HANDOFF.md`, como a skill manda.
- Detalhe na seção "Fase 4: validação da skill", no fim deste relatório, e o teste da skill com subagentes na seção "Fase 4: skill".

### Problemas encontrados e corrigidos (resumo)

| Origem | Problema | Correção |
|---|---|---|
| Fontes de tecla | Glifos como "/ b" no lugar de [ctrl] [menu]; símbolos como `stat.v` no lugar de `stat.x̄` | Keymap com 144 pares identificados visualmente; troca pela posição (`teclas.py`), com glifos = trocas em todos os manuais |
| Docling | Textos dentro de figuras não percorridos (432 no RG) | `traverse_pictures=True` |
| Docling | Item com duas caixas juntando a nota da coluna direita à sintaxe (nSolve) | Um pedaço por caixa, cortado pelo `charspan` |
| Docling | `formula` com texto vazio; aspas curvas normalizadas | Uso de `orig`; normalização no alinhamento |
| Docling | Hífen de fim de linha apagado ("userdefined") | Hífen restaurado (32 casos no RG) |
| Docling | Parágrafos partidos no meio da frase | Junção com regras que protegem sintaxe e índice |
| Docling | Itens duplicados (mesma caixa e texto) | Removidos; contam como um no passe de teclas |
| Docling | Quebras de linha perdidas na sintaxe e no código | Restauradas a partir das linhas do PyMuPDF, com recuo; expoentes com `^` no código |
| Docling | Tabelas falsas (verbetes inteiros, índices, capturas) com `--tables` | Conversão híbrida com filtro (`filtro_tabelas.py`) |
| Gerador | Verbetes do RG perdidos por título fora do negrito | Títulos pela barra cinza do PDF |
| Gerador | Seções com o mesmo nome se sobrescrevendo (53 páginas do Student Software) | Nomes únicos por capítulo |
| Gerador | `index.md` sobrescrito por `INDEX.md` (Mac sem distinção de maiúsculas) | Seção renomeada para `indice-remissivo.md` |
| Gerador | Colisões de nomes de verbete (`►sin`/`sin()`, `cos⁻¹()`, `ΔtmpCnv()`) | `slug_verbete` |

A lista completa, com números, está nas seções "Fase 3", "Correções pedidas pelo arquiteto", "Correções depois da fase 3" e "Revisão do piloto".

### Pendências conhecidas

1. **Sobrescritos no texto corrido** (fora do código) se perdem: `e-1/z` no lugar de e⁻¹ᐟᶻ.
2. **Sintaxe e código sem quebras de linha:** 5 blocos de sintaxe estatística do RG (p. 194, 198, 209, 212, 214) e 1 bloco do Handheld (p. 87), em que a contagem de caracteres não bateu.
3. **Tabelas rejeitadas pelo filtro ficam achatadas,** como a lista de variáveis `stat.*` (RG p. 182). Tabelas que o Docling não detecta (atalhos do Handheld, p. 16, 17 e 30) ficam como texto.
4. **Índice remissivo do RG:** 26,6 KB num trecho só.
5. **ALIASES:** o alvo `#()` (Indirection) não foi casado com um verbete.
6. **`TOPICOS.md`:** é rascunho por palavras-chave e precisa da revisão do arquiteto.
7. **Glifo `ICOMSymbols` U+00E0:** transcrito como `∕`, seguindo o desenho; o símbolo pretendido não foi confirmado.
8. **Exemplos não transcritos:** só os 37 verbetes prioritários do RG têm transcrição. Os demais exemplos estão como imagem, e a skill manda abrir a imagem quando o exemplo importa.

### Como refazer a conversão

```bash
caffeinate -dimsu uv run python tools/convert/converter.py
```

```bash
for m in reference-guide program-editor writing-lua-scripts lua-api handheld-guidebook student-software python; do uv run python tools/convert/json_para_md.py $m --log docs/md/_qa/fase3/log-$m.json; done
```

```bash
uv run python tools/convert/indices.py
```

```bash
uv run python tools/convert/a5.py
```

As métricas por manual saem de `tools/convert/metricas.py`. Os manuais já convertidos são pulados pelo manifesto (`docs/md/_docling/manifest.json`).

## Observações do inventário que afetam a conversão

- **Fontes de tecla:** `TINspireKeys`, `TINspireKeysCX` e `TINspireKeysTouch` aparecem em 5 dos 7 manuais. O Lua API e o Writing Lua Scripts Guide não têm nenhuma.
- **Nem todo glifo das fontes de tecla é tecla.** Pelos contextos, `TINspireKeysCX` também desenha:
  - números de chamada de figura (`À Á Â Ã…`, por exemplo "À Program Editor menu");
  - ponteiros e cursores (`÷` mão aberta, `ù` mão fechada, `é`, `ó`, `ô`, `ö`, `}` ponteiro ocupado);
  - indicadores de tela.

  O keymap vai classificar cada par como **tecla** ou **ícone**, e os ícones também viram token legível.
- **Outras fontes de símbolo**, fora do escopo de teclas, mas que afetam a fidelidade do texto (A2):
  - `ICOMSymbols`: setas de navegação (`5 6 7 8 9 :`), `“` = Cmd do Mac, `‡` = radical, e letras gregas e estatísticas (`stat.v`, `m0`, `s`);
  - `ICOM2Symbols`;
  - `TI84KeySymbols` (`Ç`);
  - `ATHENA01`;
  - `Symbol`.

  Vão para uma seção própria do keymap, "outros símbolos", tratada igual às teclas: recorte, identificação visual e token ou caractere Unicode.
- **Imagens:** o Reference Guide tem 1.181 referências de imagem e 704 únicas. Duas imagens aparecem 218 vezes cada, prováveis ícones de "Catalog >" e semelhantes, a deduplicar por hash. A tarefa estimava cerca de 1.650 imagens; a diferença vem de como o PDF reaproveita os objetos de imagem, e o A4 vai usar a contagem do Docling.
- **Uso privado (U+E000–U+F8FF):** nenhum caractere em nenhum dos 7 PDFs.
- **Páginas do Handheld Guidebook para o piloto:**
  - **42**, a da pergunta de controle 9 ("…press / b");
  - 8, a tabela de descrição das teclas;
  - 16 e 17, tabelas de atalhos;
  - 30, a página com mais glifos (88).

## Fase 4: skill `consultar-docs-ti` (2026-11-23)

A skill está em `.claude/skills/consultar-docs-ti/SKILL.md` e segue `specs/01-requisitos-skill-docs.md`, com os nomes e a estrutura reais de `docs/md/`:
- mapa dos índices;
- regra de nomes dos arquivos de verbete;
- procedimento em 9 passos;
- hierarquia das fontes;
- o que não ler;
- limites conhecidos da conversão.

**Como foi testada** (o método de escrita de skills pede o teste antes da escrita):
- **Teste de base, sem a skill:** um subagente respondeu a 4 perguntas que não estão entre as 13 de controle (RequestStr e Cancel, abrir o Catálogo, retângulo preenchido em Lua, pausar até uma tecla). Ele ficou dentro de 3 trechos por pergunta, porque o CLAUDE.md já manda seguir a spec, mas falhou em três requisitos:
  1. não consultou `.claude/rules/` nem o `HANDOFF.md` (hierarquia das fontes);
  2. viu "exemplo não transcrito" e não abriu a imagem;
  3. fez uma dedução sobre o Cancel do RequestStr sem tratá-la como hipótese com cartão de teste.
- **Teste com a skill, mesmas 4 perguntas:**
  - achou em `.claude/rules/tibasic.md` a regra confirmada de que `RequestStr` só vale em `Prgm`;
  - abriu as imagens do getKey e leu o exemplo;
  - marcou as deduções como dedução e propôs cartões de teste;
  - usou 1 ou 2 trechos por pergunta, com citações no formato da spec.
- **Ajustes depois do teste:** fechei as cinco ambiguidades que o agente apontou:
  - o que conta como trecho (índices, keymap e imagens não contam);
  - como fazer o grep do passo 1;
  - o cartão de teste fica na resposta e só vai para o `HANDOFF.md` quando a tarefa permite alterar arquivos;
  - a ordem de abertura das imagens;
  - a adaptação de exemplos para o formato de colar.

**Falta a aceitação da spec:** responder às 13 perguntas de controle numa sessão nova, seguindo só a skill, e registrar, por pergunta, os arquivos abertos e a citação. A meta é 13 de 13, com no máximo 3 arquivos por pergunta. O texto para colar na sessão nova está no `HANDOFF.md`.

## Correções depois da fase 3 (2026-11-23)

1. **Junção de linhas no código.**
   - **Pedido:** dentro de aspas, juntar com espaço; fora de aspas (parênteses), juntar sem espaço.
   - **Implementação:** todas as quebras do PDF são restauradas primeiro, e cada fronteira é decidida depois: fica, junta com espaço ou cola.
   - **Ajuste à regra literal:** colar sem espaço em todo caso fora de aspas estragava 6 linhas em que a quebra caiu num espaço do próprio código:
     - `errorMessage,callStack`, `restAngle,stiffness`, `group,function`, `/(sqdist` e `constraint,function`, no Lua API;
     - `page178`, no RG.

     A cola sem espaço vale só quando a quebra separa um nome do `(` seguinte (`polyRoots(p` + `(x),x)`) ou cai logo depois de `(` ou antes de `)`. Nos outros casos, junta com espaço.
   - **Resultado:** **1 bloco mudou**, o do Request: `polyRoots(p(x),x)`. Testes em `tests/test_json_para_md.py`.
2. **"Use para" do Reference Guide** (`docs/md/INDEX.md`).
   - O RG não tem parágrafo de apresentação; o General Information é só suporte e garantia.
   - A frase passou a vir da abertura da listagem alfabética de comandos e funções (`reference-guide/entries/_intro-alphabetical-listing.md`): "Items whose names are not alphabetic (such as +, !, and >) are listed at the end of this section, here."
   - Ela é a frase do RG mais próxima de descrever os comandos e funções, mas não é uma apresentação do manual.
3. Os JSONs do Docling do Student Software (62,5 MB e 64,9 MB) estão versionados, sem compactação (commit e7a050c). O GitHub aceitou o push, com aviso de arquivo acima de 50 MB.

Métricas depois das correções: iguais às da seção "Fase 3" (RG 0,9971, Lua API 1,0007), e A5 com as 13 perguntas achadas.

## Fase 3: conversão completa (2026-11-23)

### Docling

`tools/convert/converter.py` rodou os 7 manuais em sequência, num único processo, com CPU, `layout_batch_size=4`, `caffeinate` e o Mac na tomada. Cada manual tem duas conversões (conversão híbrida): `<manual>.json` (sem tabelas) e `<manual>-tables.json`. O RG e o Writing Lua Scripts foram pulados pelo manifesto (já convertidos no piloto).

| Manual | Páginas | Sem tabelas | Com tabelas |
|---|---|---|---|
| Reference Guide | 290 | 40.18 s | 97.92 s |
| Program Editor Guidebook | 32 | 7.67 s | 4.81 s |
| Writing Lua Scripts Guide | 10 | 5.25 s | 5.75 s |
| Lua Scripting API Reference Guide | 144 | 18.88 s | 62.32 s |
| Handheld Guidebook | 107 | 14.09 s | 15.4 s |
| Student Software Guidebook | 481 | 64.79 s | 98.68 s |
| Python Programming Guidebook | 60 | 7.87 s | 16.87 s |

**Determinismo entre processos:** o `program-editor.json` da fase 3 é idêntico byte a byte ao da tarefa 00 (SHA-256 `cd04a912f0da…`), mesmo convertido em outro processo e com o conversor reaproveitado entre manuais.

### Critérios por manual

| Manual | Trechos | A1 páginas sem marcador | A1 links quebrados | A1b >25 KB | A1b <1 KB | A2 razão total | A2 páginas fora | A3 glifos = trocas | A4 imagens citadas |
|---|---|---|---|---|---|---|---|---|---|
| Reference Guide | 441 | 0 | 0 | 1 | 230 | 0.9971 | 194, 211, 214, 241 | 354 = 354 | 704 |
| Program Editor Guidebook | 13 | 0 | 0 | 0 | 1 | 1.0004 | — | 62 = 62 | 64 |
| Writing Lua Scripts Guide | 9 | 0 | 0 | 0 | 0 | 1.0015 | — | 0 = 0 | 20 |
| Lua Scripting API Reference Guide | 58 | 0 | 0 | 0 | 3 | 1.0007 | 16, 54 | 0 = 0 | 35 |
| Handheld Guidebook | 45 | 0 | 0 | 0 | 0 | 0.9991 | 16, 30 | 851 = 851 | 138 |
| Student Software Guidebook | 183 | 0 | 0 | 0 | 2 | 0.9995 | 20, 155 | 708 = 708 | 695 |
| Python Programming Guidebook | 20 | 0 | 0 | 0 | 1 | 1.0004 | — | 60 = 60 | 41 |

### Problemas achados na conversão completa e corrigidos no gerador

| Problema | Correção |
|---|---|
| Student Software perdia 53 páginas: seções com o mesmo título em capítulos diferentes ("Creating Points and Lines" em Graphs e em Geometry) caíam no mesmo arquivo e se sobrescreviam. | `nomes_unicos`: a repetição ganha o capítulo no nome. |
| O índice remissivo do Lua API e do Student Software sumia: a seção "Index" virava `index.md`, que o Mac (sem distinção de maiúsculas) sobrescrevia com o `INDEX.md` do manual. | A seção vira `indice-remissivo.md`; `index.md` é reservado. |
| Títulos de capítulo do Lua API partidos pelo Docling ("Chapter 2" + "Touch Library") não casavam com o outline. | Os dois títulos são juntados quando formam o título do outline. |
| Itens duplicados pelo Docling (mesmo texto e mesma caixa, um filho de figura e outro de grupo), com texto repetido e "divergências" de tecla. | Pedaço duplicado removido (32 no Student Software, 12 no Handheld); no `teclas.py`, itens idênticos contam como um. **Mudança de regra:** o teste antigo "caixas iguais = ambíguo" passou a usar textos diferentes, que é a ambiguidade de verdade. |
| Números de chamada ❶–❹ do Program Editor (p. 26) como itens próprios, cruzando a borda da linha de sintaxe. | No `teclas.py`, entre caixas que se cruzam, vale o item muito menor (< 50% da área) que contém o próprio caractere. |
| Títulos de verbete que não começam em negrito (`d() (derivative)`, `∫() (integral)`) não eram vistos. O conteúdo deles caía no verbete anterior (o & (append) tinha 18 imagens). | Títulos detectados pela barra cinza de título (desenho do PDF), e não pela fonte. Agora são 428 verbetes (listagem alfabética, Symbols e Draw Commands). |
| Título `cos-1()`: o "-1" só parece sobrescrito no desenho; na camada de texto, é "-1". | Nos títulos, `-1` antes de `(` vira `⁻¹`. |
| Nomes de arquivo de verbete colidiam: `►sin` com `sin()`, e `ΔtmpCnv()` com `tmpCnv()`. | `slug_verbete`: ► → `to-`, ⁻¹ → `-1`, Δ → `delta-` (`to-sin.md`, `sin.md`, `cos-1.md`, `delta-tmpcnv.md`). |
| Capítulos não alfabéticos do RG (modelos, Symbols, Draw Commands, códigos de erro, constantes, índice). | Verbetes nas três faixas de verbetes; o resto vai para `reference-guide/<capítulo>/<seção>.md`, pelo outline, listado no `reference-guide/INDEX.md` em "Capítulos e seções fora dos verbetes". |
| Trechos acima de 25 KB. | `dividir_grandes`: divide nos títulos seguintes, sem cortar tabela, lista ou código. |
| Rótulo de capa como rodapé: a frase da capa ("Learn more about…") era descartada. | O rodapé da página 1 é mantido. |
| Páginas sem texto (Handheld p. 6, Student Software p. 9, só com o número romano). | Marcador com a nota "(página sem texto além do número da página: vi)". |
| Código Lua: a junção dentro de `{ }` juntava tabelas inteiras numa linha; o recuo se perdia; o PyMuPDF partia linhas com vão grande ("tabKey =     function()"). | Junção só em aspas e parênteses, como o arquiteto pediu; recuo restaurado pela posição x de cada linha; pedaços na mesma linha de base viram uma linha. |
| Métrica A2: o rodapé das páginas Letter fica a ~56 pt da borda, acima do corte de 45 pt. | Corte de 60 pt nas páginas Letter (792 pt) e de 45 pt no RG. A capa (p. 1) não é cortada. Os rodapés são descartados de propósito pela conversão (rótulo `page_footer`). |

### A2: páginas fora de 0,97–1,05 (todas com motivo)

- **RG p. 194, 211 e 214** (0,96–0,97): `stat.x̄1` (antes `stat.v1`, pelo keymap) se parte na contagem de palavras por causa do acento combinante.
- **RG p. 241** (0,93): repetições de palavras no fim do capítulo Symbols. Todas as palavras do PDF estão no markdown; só a contagem difere.
- **Lua API p. 16** (1,06): sumário; o número romano da página entra no texto.
- **Lua API p. 54** (1,08): o rodapé dessa página foi rotulado como texto pelo Docling e ficou no markdown.
- **Handheld p. 16 e 30, Student Software p. 20** (0,95–0,97): teclas viraram tokens, e o pdftotext junta as letras dos glifos em palavras (`b61` = menu 6 1, `gd` = shift esc).
- **Student Software p. 155** (0,95): junções de palavras do próprio Docling ("thewindow", "zoommenu").

### A3

Todos os glifos das fontes de tecla e de símbolo foram trocados (glifos = trocas em todos os manuais), inclusive dentro das tabelas aceitas. Nenhum token desconhecido.

### A4: imagens

| Manual | Bitmaps (colocações) | Únicos salvos | Ícones trocados por texto | Figuras vetoriais | Dentro de tabelas | Transcritos |
|---|---|---|---|---|---|---|
| Reference Guide | 1.184 | 693 | 474 | 11 | — | 87 exemplos (os 37 verbetes prioritários) |
| Program Editor | 50 | 50 | — | 14 | — | 39 (todas as imagens de código; as outras 25 são logotipo, diálogos e números de chamada) |
| Writing Lua Scripts | 22 | 20 | — | — | 9 | 0 (os programas do guia são texto, não imagem) |
| Lua API | 35 | 35 | — | — | 31 | — (o guia não tem programas em imagem) |
| Handheld | 157 | 133 | — | 5 | 13 | — |
| Student Software | 894 | 670 | — | 25 | 23 | — |
| Python | 41 | 41 | — | — | — | 26 (todas as imagens de código; as outras 15 são menus, diálogos e janelas de gráficos) |

**Transcrições:**
- Feitas por subagentes, um por manual, olhando cada imagem e seguindo a convenção de `tools/convert/transcricoes/reference-guide.json`.
- `[ilegível]`: só na p0007_i02 do Program Editor (uma janela de erro cobre o fim das linhas).
- Cortes marcados como `[cortado na imagem]` em 4 imagens do Python e com "…" em 3 do RG.
- Nada foi completado de memória. Os erros dos manuais foram mantidos, por exemplo `return` minúsculo e `Define subtest2(x,y)` sem `=` no Program Editor.
- Durante o trabalho, uma regeneração do RG apagou por um momento a pasta de imagens. O subagente leu as imagens restantes da versão no git e conferiu, pelo SHA-256, que as regeneradas são idênticas.

### A6: conferência visual

10 páginas sorteadas (semente 20261123), com as imagens em `docs/md/_qa/a6/`. As 5 páginas do piloto estão na seção "Piloto".

| Página | Resultado |
|---|---|
| Lua API p. 24 | Achou o problema do código Lua (tabela `{ }` numa linha só, recuo perdido), corrigido. A legenda "Listing 3.4" sai depois do código (ordem do Docling). |
| Lua API p. 49 | Fiel. A linha de código de uma linha só (`w = image:width()`) veio como texto, e "Introduced in…" virou subtítulo (rótulos do Docling). |
| Python p. 41 | Fiel, com a tabela do menu Complex Math estruturada. A seção é pequena e foi juntada à anterior (TI Rover Menu), como manda a regra. |
| RG p. 61 | Fiel no texto. Os sobrescritos no texto corrido se perdem (`e-1/z` por e⁻¹ᐟᶻ, `ez` por eᶻ): a correção de expoentes vale só para o código. |
| RG p. 152 | Fiel. As imagens da coluna esquerda ficam no lugar certo do texto. |
| RG p. 182 | A tabela de 5 colunas das variáveis `stat.*` foi rejeitada (palavras diferentes: nomes partidos na célula) e saiu achatada, com nomes partidos como `stat.dfInterac t`. |
| Student Software p. 190 | Fiel. O "—or—" do PDF sai como "-or-" (Docling). |
| Student Software p. 213 | Fiel. |
| Student Software p. 429 | Fiel, com os botões de controle e os rótulos na ordem. |
| Writing Lua Scripts p. 6 | Fiel (já conferida no piloto). |

### Índices mestres

| Arquivo | Conteúdo |
|---|---|
| `docs/md/INDEX.md` | Os 7 manuais, com índice, páginas, número de trechos e a frase de abertura de cada manual, citada com o trecho de origem. |
| `docs/md/reference-guide/ALIASES.md` | 34 sinônimos dados pelo próprio RG, mais as grafias de teclado citadas no texto (≠ `/=`, ≤ `<=`, ≥ `>=`). Um alvo ficou sem arquivo: `#()`, citado em "Indirection"; o título do verbete não começa por `#()`. |
| `docs/md/TOPICOS.md` | Rascunho gerado por palavras-chave, marcado como **rascunho para revisão do arquiteto**. |

### Pendências

1. **Tamanho no git:** os dois JSONs do Docling do Student Software (`student-software.json` com 62,5 MB e `student-software-tables.json` com 64,9 MB) passam do limite de 50 MB fixado para o stage. Ficaram fora do commit até a decisão do usuário. O resto da conversão não depende deles para ser lido.
2. **Sobrescritos no texto corrido** (fora do código) se perdem: `e-1/z`, `x2` em algumas notas do RG.
3. **Código:**
   - 5 blocos de sintaxe estatística do RG (p. 194, 198, 209, 212, 214) e 1 do Handheld (p. 87) ficaram sem as quebras de linha, porque a contagem de caracteres não bateu com o texto do Docling;
   - a sintaxe longa dos testes estatísticos continua num parágrafo só.
4. **Tabelas que o Docling não detecta:** atalhos do Handheld (p. 16 e 17) e Analyze Graph (p. 30) ficam como texto.
5. **Índice remissivo do RG:** 26,6 KB num trecho só (A1b).
6. **`TOPICOS.md`:** é rascunho e precisa da revisão do arquiteto.
7. **Fase 4** (skill e as 13 perguntas numa sessão nova): não começou.


### A1b: trechos fora de 1–25 KB

- **acima de 25 KB:** `reference-guide/indice-remissivo/indice-remissivo.md` (26.0 KB). Motivo: índice remissivo do RG; não tem título interno que permita dividir (as letras são texto, não títulos).
- **abaixo de 1 KB, RG:** 230 verbetes. Motivo: a regra "um arquivo por verbete, sempre". São verbetes curtos e verbetes de alias ("See …"), como `entries/deltalist.md`, `entries/arccos.md` e `entries/endfor.md`. A lista completa está em `docs/md/_qa/fase3/metricas-reference-guide.json`.
- **abaixo de 1 KB, Program Editor Guidebook:** `program-editor/general-information.md`. Motivo: capa e sumário, ou seção curta sem vizinha no mesmo capítulo para juntar.
- **abaixo de 1 KB, Lua Scripting API Reference Guide:** `lua-api/11-locale-library.md`, `lua-api/5-clipboard-library.md`, `lua-api/7-document-library.md`. Motivo: capa e sumário, ou seção curta sem vizinha no mesmo capítulo para juntar.
- **abaixo de 1 KB, Student Software Guidebook:** `student-software/general-information.md`, `student-software/getting-started-with-ti-nspiretm-cx-student-software.md`. Motivo: capa e sumário, ou seção curta sem vizinha no mesmo capítulo para juntar.
- **abaixo de 1 KB, Python Programming Guidebook:** `python/general-information.md`. Motivo: capa e sumário, ou seção curta sem vizinha no mesmo capítulo para juntar.

### Tabelas aceitas e rejeitadas, todos os manuais (conversão híbrida)

O motivo é o primeiro critério que falhou (ver `tools/convert/filtro_tabelas.py`). A lista desta seção substitui a da seção "Revisão do piloto", que cobria só o material do piloto.

| Manual | Regiões | Aceitas | Rejeitadas: sumário ou índice | não é grade | contém título | sobre captura | palavras diferentes | sem texto |
|---|---|---|---|---|---|---|---|---|
| Reference Guide | 219 | 85 | 15 | 112 | 4 | 0 | 3 | 0 |
| Program Editor Guidebook | 4 | 3 | 1 | 0 | 0 | 0 | 0 | 0 |
| Writing Lua Scripts Guide | 4 | 3 | 1 | 0 | 0 | 0 | 0 | 0 |
| Lua Scripting API Reference Guide | 287 | 271 | 12 | 2 | 0 | 0 | 2 | 0 |
| Handheld Guidebook | 20 | 14 | 3 | 3 | 0 | 0 | 0 | 0 |
| Student Software Guidebook | 68 | 44 | 17 | 4 | 0 | 0 | 3 | 0 |
| Python Programming Guidebook | 62 | 56 | 3 | 2 | 1 | 0 | 0 | 0 |

#### Reference Guide

**Aceitas (85):** p. 14 (3×2); p. 15 (11×2); p. 15 (9×2); p. 16 (7×2); p. 16 (6×2); p. 16 (6×2); p. 16 (6×2); p. 17 (5×2); p. 27 (2×2); p. 28 (5×2); p. 28 (3×2); p. 29 (3×2); p. 46 (8×2); p. 58 (10×2); p. 59 (12×3); p. 59 (8×2); p. 72 (10×2); p. 76 (6×2); p. 81 (8×2); p. 85 (14×3); p. 86 (21×3); p. 87 (15×3); p. 88 (4×3); p. 88 (2×3); p. 90 (9×3); p. 103 (9×2); p. 104 (9×2); p. 105 (7×2); p. 105 (5×2); p. 105 (6×2); p. 106 (3×2); p. 106 (6×2); p. 107 (6×2); p. 110 (10×2); p. 113 (7×2); p. 114 (7×2); p. 118 (7×2); p. 121 (6×2); p. 122 (12×2); p. 122 (6×2); p. 123 (18×2); p. 133 (13×2); p. 141 (7×2); p. 142 (4×2); p. 146 (7×2); p. 146 (2×2); p. 147 (7×2); p. 168 (9×3); p. 175 (7×2); p. 193 (2×2); p. 194 (6×2); p. 194 (9×2); p. 198 (7×2); p. 198 (5×2); p. 199 (4×2); p. 200 (9×3); p. 201 (12×2); p. 202 (15×2); p. 210 (7×2); p. 210 (5×2); p. 211 (8×2); p. 211 (3×2); p. 212 (6×2); p. 212 (6×2); p. 213 (6×2); p. 213 (7×2); p. 214 (6×2); p. 242 (4×2); p. 244 (4×2); p. 259 (19×2); p. 259 (2×2); p. 260 (12×2); p. 261 (19×2); p. 263 (6×2); p. 264 (7×2); p. 266 (26×3); p. 267 (15×2); p. 268 (18×2); p. 269 (21×2); p. 270 (24×2); p. 271 (19×2); p. 272 (19×2); p. 273 (8×2); p. 275 (16×2); p. 276 (11×2)

**Rejeitadas (134):**

| Página | Grade | Caixa (pt) | Motivo |
|---|---|---|---|
| 3 | 37×2 | 27, 63, 350, 469 | sumário ou índice (document_index) |
| 4 | 11×2 | 27, 31, 350, 218 | sumário ou índice (document_index) |
| 12 | 0×0 | 195, 126, 332, 191 | não é grade ≥ 2×2 (0×0) |
| 12 | 0×0 | 195, 298, 331, 441 | não é grade ≥ 2×2 (0×0) |
| 20 | 0×0 | 195, 239, 333, 336 | não é grade ≥ 2×2 (0×0) |
| 21 | 0×0 | 195, 69, 332, 177 | não é grade ≥ 2×2 (0×0) |
| 21 | 0×0 | 195, 468, 332, 493 | não é grade ≥ 2×2 (0×0) |
| 27 | 0×0 | 195, 39, 331, 62 | não é grade ≥ 2×2 (0×0) |
| 27 | 0×0 | 195, 132, 332, 212 | não é grade ≥ 2×2 (0×0) |
| 29 | 5×2 | 30, 240, 349, 310 | contém título de verbete |
| 30 | 0×0 | 195, 115, 332, 181 | não é grade ≥ 2×2 (0×0) |
| 32 | 0×0 | 195, 413, 331, 478 | não é grade ≥ 2×2 (0×0) |
| 33 | 0×0 | 195, 172, 332, 245 | não é grade ≥ 2×2 (0×0) |
| 49 | 0×0 | 195, 463, 332, 514 | não é grade ≥ 2×2 (0×0) |
| 51 | 0×0 | 195, 154, 331, 225 | não é grade ≥ 2×2 (0×0) |
| 51 | 0×0 | 195, 368, 332, 451 | não é grade ≥ 2×2 (0×0) |
| 53 | 0×0 | 195, 284, 332, 336 | não é grade ≥ 2×2 (0×0) |
| 53 | 0×0 | 195, 388, 332, 486 | não é grade ≥ 2×2 (0×0) |
| 55 | 0×0 | 206, 164, 343, 200 | não é grade ≥ 2×2 (0×0) |
| 57 | 0×0 | 195, 71, 331, 117 | não é grade ≥ 2×2 (0×0) |
| 57 | 0×0 | 195, 318, 332, 459 | não é grade ≥ 2×2 (0×0) |
| 62 | 0×0 | 195, 340, 332, 397 | não é grade ≥ 2×2 (0×0) |
| 73 | 0×0 | 196, 69, 331, 152 | não é grade ≥ 2×2 (0×0) |
| 73 | 0×0 | 195, 203, 332, 261 | não é grade ≥ 2×2 (0×0) |
| 76 | 0×0 | 195, 156, 331, 168 | não é grade ≥ 2×2 (0×0) |
| 78 | 0×0 | 195, 274, 331, 347 | não é grade ≥ 2×2 (0×0) |
| 79 | 0×0 | 195, 182, 331, 208 | não é grade ≥ 2×2 (0×0) |
| 81 | 2×2 | 29, 472, 348, 507 | contém título de verbete |
| 88 | 3×2 | 27, 365, 349, 447 | contém título de verbete |
| 89 | 0×0 | 195, 195, 332, 296 | não é grade ≥ 2×2 (0×0) |
| 90 | 3×2 | 28, 336, 349, 421 | contém título de verbete |
| 91 | 0×0 | 195, 141, 332, 220 | não é grade ≥ 2×2 (0×0) |
| 93 | 0×0 | 195, 68, 331, 111 | não é grade ≥ 2×2 (0×0) |
| 93 | 0×0 | 195, 159, 332, 225 | não é grade ≥ 2×2 (0×0) |
| 93 | 0×0 | 195, 394, 331, 488 | não é grade ≥ 2×2 (0×0) |
| 94 | 0×0 | 195, 174, 331, 206 | não é grade ≥ 2×2 (0×0) |
| 95 | 1×1 | 194, 172, 346, 225 | não é grade ≥ 2×2 (1×1) |
| 96 | 0×0 | 196, 39, 331, 62 | não é grade ≥ 2×2 (0×0) |
| 96 | 0×0 | 195, 214, 331, 241 | não é grade ≥ 2×2 (0×0) |
| 96 | 0×0 | 195, 370, 332, 407 | não é grade ≥ 2×2 (0×0) |
| 100 | 0×0 | 195, 86, 331, 111 | não é grade ≥ 2×2 (0×0) |
| 100 | 0×0 | 195, 153, 332, 236 | não é grade ≥ 2×2 (0×0) |
| 100 | 0×0 | 194, 340, 332, 376 | não é grade ≥ 2×2 (0×0) |
| 101 | 0×0 | 195, 439, 331, 451 | não é grade ≥ 2×2 (0×0) |
| 110 | 0×0 | 195, 347, 332, 380 | não é grade ≥ 2×2 (0×0) |
| 111 | 0×0 | 195, 40, 332, 141 | não é grade ≥ 2×2 (0×0) |
| 111 | 0×0 | 195, 233, 332, 295 | não é grade ≥ 2×2 (0×0) |
| 114 | 0×0 | 195, 393, 332, 425 | não é grade ≥ 2×2 (0×0) |
| 115 | 0×0 | 195, 38, 332, 198 | não é grade ≥ 2×2 (0×0) |
| 116 | 1×1 | 195, 39, 331, 63 | não é grade ≥ 2×2 (1×1) |
| 116 | 0×0 | 195, 295, 331, 333 | não é grade ≥ 2×2 (0×0) |
| 118 | 0×0 | 195, 276, 331, 323 | não é grade ≥ 2×2 (0×0) |
| 118 | 0×0 | 195, 408, 331, 459 | não é grade ≥ 2×2 (0×0) |
| 120 | 1×1 | 194, 197, 345, 286 | não é grade ≥ 2×2 (1×1) |
| 124 | 0×0 | 195, 111, 332, 165 | não é grade ≥ 2×2 (0×0) |
| 124 | 0×0 | 195, 309, 342, 398 | não é grade ≥ 2×2 (0×0) |
| 125 | 0×0 | 195, 176, 331, 218 | não é grade ≥ 2×2 (0×0) |
| 127 | 0×0 | 194, 471, 332, 498 | não é grade ≥ 2×2 (0×0) |
| 128 | 0×0 | 194, 137, 332, 192 | não é grade ≥ 2×2 (0×0) |
| 128 | 0×0 | 194, 344, 332, 428 | não é grade ≥ 2×2 (0×0) |
| 129 | 1×1 | 194, 22, 345, 118 | não é grade ≥ 2×2 (1×1) |
| 130 | 0×0 | 195, 63, 332, 113 | não é grade ≥ 2×2 (0×0) |
| 130 | 0×0 | 195, 265, 332, 346 | não é grade ≥ 2×2 (0×0) |
| 131 | 0×0 | 195, 409, 332, 454 | não é grade ≥ 2×2 (0×0) |
| 134 | 0×0 | 195, 39, 332, 123 | não é grade ≥ 2×2 (0×0) |
| 135 | 0×0 | 195, 39, 331, 87 | não é grade ≥ 2×2 (0×0) |
| 136 | 0×0 | 195, 266, 332, 312 | não é grade ≥ 2×2 (0×0) |
| 140 | 0×0 | 195, 233, 332, 278 | não é grade ≥ 2×2 (0×0) |
| 142 | 0×0 | 195, 166, 332, 363 | não é grade ≥ 2×2 (0×0) |
| 143 | 0×0 | 195, 39, 332, 76 | não é grade ≥ 2×2 (0×0) |
| 143 | 0×0 | 195, 248, 332, 293 | não é grade ≥ 2×2 (0×0) |
| 144 | 0×0 | 195, 40, 331, 111 | não é grade ≥ 2×2 (0×0) |
| 144 | 0×0 | 195, 193, 331, 306 | não é grade ≥ 2×2 (0×0) |
| 149 | 0×0 | 195, 408, 331, 447 | não é grade ≥ 2×2 (0×0) |
| 150 | 0×0 | 195, 107, 332, 133 | não é grade ≥ 2×2 (0×0) |
| 150 | 0×0 | 195, 340, 332, 366 | não é grade ≥ 2×2 (0×0) |
| 150 | 1×1 | 194, 425, 348, 479 | não é grade ≥ 2×2 (1×1) |
| 154 | 0×0 | 195, 39, 331, 109 | não é grade ≥ 2×2 (0×0) |
| 158 | 1×1 | 193, 387, 345, 462 | não é grade ≥ 2×2 (1×1) |
| 159 | 0×0 | 202, 376, 338, 415 | não é grade ≥ 2×2 (0×0) |
| 159 | 0×0 | 202, 457, 338, 494 | não é grade ≥ 2×2 (0×0) |
| 167 | 0×0 | 195, 295, 332, 401 | não é grade ≥ 2×2 (0×0) |
| 169 | 0×0 | 202, 121, 338, 156 | não é grade ≥ 2×2 (0×0) |
| 170 | 0×0 | 201, 72, 338, 108 | não é grade ≥ 2×2 (0×0) |
| 172 | 0×0 | 195, 227, 331, 300 | não é grade ≥ 2×2 (0×0) |
| 172 | 0×0 | 195, 333, 331, 357 | não é grade ≥ 2×2 (0×0) |
| 172 | 0×0 | 195, 390, 331, 439 | não é grade ≥ 2×2 (0×0) |
| 177 | 0×0 | 195, 39, 331, 62 | não é grade ≥ 2×2 (0×0) |
| 179 | 0×0 | 195, 395, 332, 482 | não é grade ≥ 2×2 (0×0) |
| 182 | 0×0 | 194, 38, 332, 219 | não é grade ≥ 2×2 (0×0) |
| 182 | 22×5 | 34, 249, 342, 509 | palavras diferentes do PDF (faltam 5, sobram 0 de 217) |
| 183 | 4×5 | 34, 27, 327, 81 | palavras diferentes do PDF (faltam 2, sobram 0 de 37) |
| 185 | 0×0 | 195, 40, 332, 139 | não é grade ≥ 2×2 (0×0) |
| 186 | 0×0 | 195, 38, 332, 90 | não é grade ≥ 2×2 (0×0) |
| 189 | 0×0 | 194, 241, 332, 333 | não é grade ≥ 2×2 (0×0) |
| 189 | 0×0 | 195, 409, 332, 435 | não é grade ≥ 2×2 (0×0) |
| 195 | 0×0 | 195, 39, 331, 86 | não é grade ≥ 2×2 (0×0) |
| 195 | 0×0 | 195, 266, 332, 325 | não é grade ≥ 2×2 (0×0) |
| 203 | 0×0 | 195, 40, 332, 141 | não é grade ≥ 2×2 (0×0) |
| 203 | 0×0 | 195, 199, 331, 234 | não é grade ≥ 2×2 (0×0) |
| 203 | 1×1 | 195, 381, 331, 463 | não é grade ≥ 2×2 (1×1) |
| 206 | 0×0 | 195, 72, 331, 119 | não é grade ≥ 2×2 (0×0) |
| 206 | 0×0 | 195, 364, 331, 387 | não é grade ≥ 2×2 (0×0) |
| 215 | 0×0 | 195, 75, 332, 138 | não é grade ≥ 2×2 (0×0) |
| 215 | 0×0 | 195, 245, 331, 271 | não é grade ≥ 2×2 (0×0) |
| 215 | 1×1 | 195, 303, 331, 326 | não é grade ≥ 2×2 (1×1) |
| 216 | 0×0 | 195, 110, 331, 135 | não é grade ≥ 2×2 (0×0) |
| 216 | 0×0 | 195, 178, 331, 201 | não é grade ≥ 2×2 (0×0) |
| 216 | 0×0 | 195, 346, 332, 372 | não é grade ≥ 2×2 (0×0) |
| 217 | 0×0 | 195, 99, 331, 156 | não é grade ≥ 2×2 (0×0) |
| 217 | 1×1 | 195, 334, 331, 383 | não é grade ≥ 2×2 (1×1) |
| 217 | 0×0 | 195, 402, 331, 425 | não é grade ≥ 2×2 (0×0) |
| 225 | 0×0 | 194, 42, 332, 123 | não é grade ≥ 2×2 (0×0) |
| 227 | 0×0 | 195, 342, 331, 394 | não é grade ≥ 2×2 (0×0) |
| 233 | 0×0 | 195, 41, 331, 78 | não é grade ≥ 2×2 (0×0) |
| 234 | 0×0 | 195, 283, 331, 318 | não é grade ≥ 2×2 (0×0) |
| 257 | 0×0 | 195, 433, 332, 497 | não é grade ≥ 2×2 (0×0) |
| 258 | 0×0 | 194, 38, 332, 199 | não é grade ≥ 2×2 (0×0) |
| 258 | 0×0 | 195, 218, 332, 312 | não é grade ≥ 2×2 (0×0) |
| 258 | 0×0 | 195, 331, 332, 402 | não é grade ≥ 2×2 (0×0) |
| 274 | 10×2 | 28, 21, 350, 405 | palavras diferentes do PDF (faltam 2, sobram 1 de 152) |
| 278 | 28×4 | 27, 48, 350, 505 | sumário ou índice (document_index) |
| 279 | 44×4 | 27, 31, 351, 508 | sumário ou índice (document_index) |
| 280 | 46×4 | 27, 29, 351, 511 | sumário ou índice (document_index) |
| 281 | 49×4 | 28, 28, 351, 505 | sumário ou índice (document_index) |
| 282 | 47×4 | 28, 29, 351, 512 | sumário ou índice (document_index) |
| 283 | 46×4 | 27, 29, 351, 511 | sumário ou índice (document_index) |
| 284 | 47×4 | 28, 29, 350, 507 | sumário ou índice (document_index) |
| 285 | 48×4 | 28, 29, 351, 512 | sumário ou índice (document_index) |
| 286 | 47×4 | 28, 30, 351, 513 | sumário ou índice (document_index) |
| 287 | 49×4 | 27, 30, 351, 513 | sumário ou índice (document_index) |
| 288 | 43×4 | 27, 29, 350, 508 | sumário ou índice (document_index) |
| 289 | 48×4 | 28, 28, 351, 508 | sumário ou índice (document_index) |
| 290 | 18×2 | 28, 48, 181, 287 | sumário ou índice (document_index) |

#### Program Editor Guidebook

**Aceitas (3):** p. 29 (3×2); p. 30 (2×2); p. 31 (3×2)

**Rejeitadas (1):**

| Página | Grade | Caixa (pt) | Motivo |
|---|---|---|---|
| 3 | 23×1 | 28, 62, 350, 330 | sumário ou índice (document_index) |

#### Writing Lua Scripts Guide

**Aceitas (3):** p. 5 (10×3); p. 5 (3×2); p. 6 (4×2)

**Rejeitadas (1):**

| Página | Grade | Caixa (pt) | Motivo |
|---|---|---|---|
| 3 | 19×2 | 71, 129, 540, 373 | sumário ou índice (document_index) |

#### Lua Scripting API Reference Guide

**Aceitas (271):** p. 17 (5×6); p. 18 (4×8); p. 19 (4×3); p. 20 (2×3); p. 22 (5×3); p. 27 (5×2); p. 27 (4×2); p. 31 (12×4); p. 32 (21×4); p. 42 (2×3); p. 44 (5×3); p. 45 (5×2); p. 55 (5×2); p. 55 (3×6); p. 56 (3×2); p. 61 (4×3); p. 61 (5×3); p. 67 (2×3); p. 67 (5×3); p. 67 (3×3); p. 68 (4×3); p. 68 (5×3); p. 68 (5×3); p. 69 (6×3); p. 69 (4×3); p. 69 (4×3); p. 69 (4×3); p. 70 (4×3); p. 70 (4×3); p. 70 (4×3); p. 70 (4×3); p. 71 (3×3); p. 71 (3×3); p. 71 (5×3); p. 71 (5×3); p. 72 (4×3); p. 72 (5×3); p. 72 (3×3); p. 72 (3×3); p. 73 (3×3); p. 73 (3×3); p. 73 (4×3); p. 73 (4×3); p. 74 (3×3); p. 74 (4×3); p. 74 (4×3); p. 74 (5×3); p. 75 (5×3); p. 75 (4×3); p. 75 (3×3); p. 76 (4×3); p. 76 (3×3); p. 76 (3×3); p. 76 (6×3); p. 77 (3×3); p. 77 (4×3); p. 77 (4×3); p. 77 (4×3); p. 78 (4×3); p. 78 (4×3); p. 78 (3×3); p. 78 (4×3); p. 78 (2×3); p. 79 (3×3); p. 79 (3×3); p. 79 (4×3); p. 79 (4×3); p. 79 (4×3); p. 80 (3×3); p. 80 (4×3); p. 80 (4×3); p. 80 (3×3); p. 81 (3×3); p. 81 (3×3); p. 81 (5×3); p. 81 (5×3); p. 82 (3×3); p. 82 (3×3); p. 82 (3×3); p. 82 (3×3); p. 83 (4×3); p. 83 (3×3); p. 83 (3×3); p. 83 (3×3); p. 84 (3×3); p. 84 (3×3); p. 84 (3×3); p. 84 (4×3); p. 84 (2×3); p. 85 (3×3); p. 85 (4×3); p. 85 (4×3); p. 85 (4×3); p. 86 (4×3); p. 86 (4×3); p. 86 (4×3); p. 87 (4×3); p. 87 (4×3); p. 87 (4×3); p. 88 (4×3); p. 88 (4×3); p. 88 (3×3); p. 88 (4×3); p. 89 (3×3); p. 89 (3×3); p. 89 (5×3); p. 90 (3×3); p. 90 (3×3); p. 90 (3×3); p. 90 (4×3); p. 91 (3×3); p. 91 (3×3); p. 91 (3×3); p. 91 (3×3); p. 91 (2×3); p. 92 (2×3); p. 92 (3×3); p. 92 (3×3); p. 92 (3×3); p. 92 (3×3); p. 93 (3×3); p. 93 (4×3); p. 93 (4×3); p. 93 (4×3); p. 94 (4×3); p. 94 (4×3); p. 94 (4×3); p. 95 (4×3); p. 95 (4×3); p. 95 (3×3); p. 95 (5×3); p. 96 (3×3); p. 96 (3×3); p. 96 (5×3); p. 96 (3×3); p. 97 (3×3); p. 97 (4×3); p. 97 (6×3); p. 98 (3×3); p. 98 (3×3); p. 98 (3×3); p. 98 (3×3); p. 99 (2×3); p. 99 (4×3); p. 99 (4×3); p. 99 (6×3); p. 100 (5×3); p. 100 (4×3); p. 101 (4×3); p. 101 (3×3); p. 101 (4×3); p. 101 (3×3); p. 101 (3×3); p. 102 (3×3); p. 102 (3×3); p. 102 (4×3); p. 102 (3×3); p. 103 (4×3); p. 103 (4×3); p. 103 (4×3); p. 103 (4×3); p. 104 (5×3); p. 104 (5×3); p. 104 (4×3); p. 104 (4×3); p. 105 (4×3); p. 105 (4×3); p. 105 (4×3); p. 105 (4×3); p. 106 (4×3); p. 106 (3×3); p. 107 (4×3); p. 107 (8×3); p. 107 (7×3); p. 108 (4×2); p. 108 (9×3); p. 108 (6×2); p. 108 (6×3); p. 109 (3×2); p. 109 (7×3); p. 109 (5×2); p. 109 (6×3); p. 109 (4×2); p. 110 (7×3); p. 110 (3×2); p. 110 (6×3); p. 110 (4×2); p. 110 (2×3); p. 111 (5×3); p. 111 (3×2); p. 111 (5×3); p. 111 (2×2); p. 111 (8×3); p. 111 (2×2); p. 112 (4×2); p. 112 (3×3); p. 112 (3×3); p. 112 (4×3); p. 113 (4×3); p. 113 (3×3); p. 113 (3×3); p. 113 (4×3); p. 114 (3×3); p. 114 (4×3); p. 114 (4×3); p. 114 (4×3); p. 115 (4×3); p. 115 (4×3); p. 115 (3×3); p. 115 (3×3); p. 116 (4×3); p. 116 (5×3); p. 116 (6×3); p. 117 (5×3); p. 117 (7×3); p. 117 (7×3); p. 118 (4×2); p. 118 (5×3); p. 118 (5×3); p. 119 (3×3); p. 119 (3×3); p. 119 (3×2); p. 120 (3×2); p. 120 (3×3); p. 121 (21×5); p. 121 (4×3); p. 122 (2×3); p. 122 (6×3); p. 122 (5×2); p. 124 (5×3); p. 124 (5×3); p. 125 (4×2); p. 125 (5×3); p. 125 (4×3); p. 126 (3×3); p. 126 (5×3); p. 127 (4×3); p. 127 (3×3); p. 127 (3×3); p. 128 (4×3); p. 128 (3×3); p. 128 (4×3); p. 128 (2×3); p. 129 (3×3); p. 129 (4×3); p. 130 (4×3); p. 130 (3×3); p. 130 (2×2); p. 131 (3×2); p. 131 (3×3); p. 131 (4×3); p. 131 (2×3); p. 132 (2×3); p. 132 (8×2); p. 132 (4×2); p. 133 (6×2); p. 133 (4×3); p. 133 (4×2); p. 133 (5×3); p. 134 (5×3); p. 134 (4×2); p. 134 (5×3); p. 135 (4×3); p. 135 (4×3); p. 135 (5×3); p. 135 (3×3); p. 136 (2×3); p. 136 (4×3); p. 136 (2×2); p. 136 (4×3); p. 139 (9×3)

**Rejeitadas (16):**

| Página | Grade | Caixa (pt) | Motivo |
|---|---|---|---|
| 3 | 43×2 | 71, 130, 540, 702 | sumário ou índice (document_index) |
| 4 | 44×2 | 71, 81, 540, 694 | sumário ou índice (document_index) |
| 5 | 44×2 | 71, 80, 540, 696 | sumário ou índice (document_index) |
| 6 | 42×2 | 71, 81, 540, 689 | sumário ou índice (document_index) |
| 7 | 48×2 | 71, 80, 540, 700 | sumário ou índice (document_index) |
| 8 | 48×2 | 89, 80, 540, 689 | sumário ou índice (document_index) |
| 9 | 47×2 | 85, 80, 540, 689 | sumário ou índice (document_index) |
| 10 | 48×2 | 85, 81, 540, 690 | sumário ou índice (document_index) |
| 11 | 47×2 | 70, 81, 540, 699 | sumário ou índice (document_index) |
| 12 | 27×2 | 71, 81, 540, 451 | sumário ou índice (document_index) |
| 13 | 5×2 | 71, 134, 540, 227 | sumário ou índice (document_index) |
| 14 | 27×2 | 71, 135, 541, 691 | sumário ou índice (document_index) |
| 49 | 1×1 | 84, 97, 528, 118 | não é grade ≥ 2×2 (1×1) |
| 50 | 1×1 | 82, 212, 528, 234 | não é grade ≥ 2×2 (1×1) |
| 138 | 9×3 | 118, 216, 494, 339 | palavras diferentes do PDF (faltam 3, sobram 0 de 87) |
| 138 | 4×4 | 106, 566, 505, 649 | palavras diferentes do PDF (faltam 2, sobram 0 de 44) |

#### Handheld Guidebook

**Aceitas (14):** p. 7 (3×4); p. 8 (4×4); p. 13 (15×2); p. 14 (4×2); p. 14 (4×2); p. 62 (6×3); p. 68 (3×2); p. 69 (10×2); p. 73 (7×2); p. 81 (2×2); p. 82 (14×2); p. 94 (3×2); p. 95 (20×2); p. 96 (4×2)

**Rejeitadas (6):**

| Página | Grade | Caixa (pt) | Motivo |
|---|---|---|---|
| 3 | 39×2 | 27, 62, 350, 515 | sumário ou índice (document_index) |
| 4 | 35×2 | 27, 31, 350, 506 | sumário ou índice (document_index) |
| 5 | 6×2 | 28, 31, 350, 107 | sumário ou índice (document_index) |
| 22 | 0×0 | 42, 67, 223, 103 | não é grade ≥ 2×2 (0×0) |
| 53 | 6×1 | 27, 129, 350, 258 | não é grade ≥ 2×2 (6×1) |
| 73 | 1×2 | 45, 21, 171, 62 | não é grade ≥ 2×2 (1×2) |

#### Student Software Guidebook

**Aceitas (44):** p. 16 (16×2); p. 17 (19×2); p. 18 (16×2); p. 19 (13×2); p. 19 (2×2); p. 34 (3×2); p. 35 (9×2); p. 36 (3×2); p. 37 (2×2); p. 37 (5×2); p. 38 (4×2); p. 39 (7×2); p. 86 (5×3); p. 120 (7×2); p. 123 (4×2); p. 124 (8×3); p. 142 (5×2); p. 143 (3×2); p. 151 (10×2); p. 182 (7×2); p. 234 (7×2); p. 262 (4×2); p. 289 (9×2); p. 290 (13×2); p. 357 (6×3); p. 360 (3×3); p. 361 (6×3); p. 363 (3×3); p. 363 (5×3); p. 364 (5×3); p. 374 (3×3); p. 381 (3×2); p. 381 (2×2); p. 382 (3×2); p. 382 (3×2); p. 383 (6×2); p. 405 (5×2); p. 409 (12×2); p. 445 (3×2); p. 446 (4×2); p. 462 (4×3); p. 464 (3×2); p. 465 (16×2); p. 466 (6×2)

**Rejeitadas (24):**

| Página | Grade | Caixa (pt) | Motivo |
|---|---|---|---|
| 3 | 40×2 | 27, 62, 350, 520 | sumário ou índice (document_index) |
| 4 | 41×2 | 28, 30, 350, 510 | sumário ou índice (document_index) |
| 5 | 45×2 | 31, 31, 350, 481 | sumário ou índice (document_index) |
| 6 | 46×2 | 27, 31, 350, 510 | sumário ou índice (document_index) |
| 7 | 45×2 | 27, 30, 350, 508 | sumário ou índice (document_index) |
| 8 | 33×2 | 27, 31, 350, 425 | sumário ou índice (document_index) |
| 96 | 0×0 | 42, 350, 223, 444 | não é grade ≥ 2×2 (0×0) |
| 125 | 0×0 | 27, 279, 209, 335 | não é grade ≥ 2×2 (0×0) |
| 145 | 0×0 | 43, 343, 223, 481 | não é grade ≥ 2×2 (0×0) |
| 373 | 11×3 | 27, 20, 350, 504 | palavras diferentes do PDF (faltam 2, sobram 1 de 227) |
| 467 | 1×1 | 28, 21, 218, 284 | não é grade ≥ 2×2 (1×1) |
| 469 | 47×4 | 28, 31, 350, 503 | sumário ou índice (document_index) |
| 470 | 47×4 | 27, 29, 351, 506 | sumário ou índice (document_index) |
| 471 | 48×4 | 28, 29, 350, 506 | sumário ou índice (document_index) |
| 472 | 47×4 | 27, 29, 351, 502 | palavras diferentes do PDF (faltam 5, sobram 0 de 285) |
| 473 | 45×4 | 28, 30, 350, 505 | sumário ou índice (document_index) |
| 474 | 48×4 | 27, 29, 351, 509 | sumário ou índice (document_index) |
| 475 | 48×4 | 27, 29, 350, 505 | sumário ou índice (document_index) |
| 476 | 50×4 | 28, 28, 350, 513 | sumário ou índice (document_index) |
| 477 | 47×4 | 28, 29, 350, 504 | sumário ou índice (document_index) |
| 478 | 51×4 | 27, 28, 350, 513 | sumário ou índice (document_index) |
| 479 | 48×4 | 28, 29, 351, 504 | palavras diferentes do PDF (faltam 4, sobram 0 de 316) |
| 480 | 49×4 | 27, 28, 351, 509 | sumário ou índice (document_index) |
| 481 | 34×2 | 28, 31, 181, 480 | sumário ou índice (document_index) |

#### Python Programming Guidebook

**Aceitas (56):** p. 4 (2×2); p. 4 (2×2); p. 14 (8×2); p. 15 (4×3); p. 16 (9×3); p. 17 (12×3); p. 18 (3×2); p. 18 (11×2); p. 18 (8×2); p. 19 (6×2); p. 19 (15×2); p. 19 (3×2); p. 20 (5×2); p. 20 (5×2); p. 21 (12×2); p. 21 (3×2); p. 21 (4×2); p. 22 (7×2); p. 23 (8×2); p. 24 (2×2); p. 24 (10×2); p. 25 (11×2); p. 25 (7×2); p. 26 (2×2); p. 26 (4×2); p. 26 (4×2); p. 26 (3×2); p. 27 (3×2); p. 27 (3×2); p. 27 (3×2); p. 28 (9×2); p. 29 (6×2); p. 30 (4×2); p. 31 (12×2); p. 32 (4×2); p. 32 (6×2); p. 34 (2×2); p. 34 (12×2); p. 35 (11×2); p. 36 (10×2); p. 37 (7×2); p. 38 (18×2); p. 39 (12×2); p. 39 (7×2); p. 40 (8×2); p. 41 (14×2); p. 42 (7×2); p. 43 (13×2); p. 44 (2×2); p. 44 (12×2); p. 45 (9×2); p. 46 (5×2); p. 48 (4×2); p. 50 (11×3); p. 51 (13×2); p. 52 (21×2)

**Rejeitadas (6):**

| Página | Grade | Caixa (pt) | Motivo |
|---|---|---|---|
| 3 | 27×2 | 27, 53, 350, 413 | sumário ou índice (document_index) |
| 6 | 2×2 | 28, 69, 350, 229 | contém título de seção |
| 13 | 16×2 | 27, 108, 350, 370 | sumário ou índice (document_index) |
| 33 | 18×1 | 27, 21, 63, 293 | não é grade ≥ 2×2 (18×1) |
| 45 | 1×2 | 28, 22, 350, 111 | não é grade ≥ 2×2 (1×2) |
| 49 | 3×2 | 28, 44, 350, 94 | sumário ou índice (document_index) |

### A5: perguntas de controle (todas encontradas)

Gerado por `tools/convert/a5.py`, que faz grep em `docs/md/`, fora de `_qa/`, `_docling/` e dos arquivos de índice.

| # | Pergunta | Arquivo | Página | Linha encontrada |
|---|---|---|---|---|
| 1 | RG nSolve: 3 formas, a última com lowBound,upBound | `reference-guide/entries/nsolve.md` | 131 | nSolve(Equation,Var[=Guess]) ⇒ number or error_string |
| 1 | RG nSolve: 3 formas, a última com lowBound,upBound | `reference-guide/entries/nsolve.md` | 131 | nSolve(Equation,Var [=Guess],lowBound) ⇒ number or error_string |
| 1 | RG nSolve: 3 formas, a última com lowBound,upBound | `reference-guide/entries/nsolve.md` | 131 | nSolve(Equation,Var [=Guess],lowBound,upBound) ⇒ number or error_string |
| 2 | RG Request | `reference-guide/entries/request.md` | 154 | Request promptString, var[, DispFlag [, statusVar]] |
| 3 | RG DelVar | `reference-guide/entries/delvar.md` | 53 | Deletes the specified variable or variable group from memory. |
| 4 | RG códigos de erro: 870 | `reference-guide/error-codes-and-messages/error-codes-and-messages.md` | 271 | \| 870 \| Reserved name or system variable \| |
| 5 | RG format(): F[n] | `reference-guide/entries/format.md` | 78 | formatString is a string and must be in the form: "F[n]", "S[n]", "E[n]", "G[n][c]", where [ ] indicate optional portions. |
| 6 | Program Editor: cores | `program-editor/getting-started-with-the-program-editor.md` | 4 | - Syntax highlighting provides visual aid for different program elements as follows: Keywords/built-in commands in blue, Operators in red, Strings in green, Com |
| 7 | Program Editor: caminho de menu de Find and Replace | `program-editor/defining-a-program-or-function.md` | 11 | ## Finding and Replacing Text |
| 7 | Program Editor: caminho de menu de Find and Replace | `program-editor/defining-a-program-or-function.md` | 11 | 1. From the Actions menu, click Find and Replace. |
| 8 | Student Software: Refresh Libraries | `student-software/using-library-objects.md` | 439 | - From the Tools menu, click Refresh Libraries. |
| 8 | Student Software: Refresh Libraries | `student-software/using-library-objects.md` | 439 | Handheld: Press [ctrl] [menu] and click Refresh Libraries. |
| 9 | Handheld: menu de contexto | `handheld-guidebook/working-with-applications.md` | 42 | - To access a context-sensitive menu from an application, press [ctrl] [menu]. |
| 10 | Student Software: nomes de variáveis | `student-software/naming-variables.md` | 119 | - Variable names must be in one of the forms xxx or xxx.yyy. The xxx part can have 1 to 16 characters. The yyy part, if used, can have 1 to 15 characters. If yo |
| 11 | Writing Lua Scripts | `writing-lua-scripts/inserting-new-scripts.md` | 6 | 2. Click Insert > Script Editor > Insert Script. |
| 11 | Writing Lua Scripts | `writing-lua-scripts/setting-minimum-api-level.md` | 8 | Clicking Set Script resets (updates) a script application in a TI-Nspire™ document. However, the script and script application are not saved until you save the  |
| 12 | Lua API: math.eval | `lua-api/12.1-eval.md` | 52 | math.eval is not available during script initialization. |
| 12 | Lua API: math.eval | `lua-api/12.1-eval.md` | 51 | local mx = tostring(x):gsub("e", string.uchar(0xF000)) |
| 13 | Python: respostas numéricas | `python/getting-started-with-python-programming.md` | 4 | Note: Some numeric answers may vary from the Calculator results due to differences in the underlying math implementations. |

0 padrão(ões) não encontrado(s)

## Correções pedidas pelo arquiteto (2026-11-23)

Todas em `tools/convert/json_para_md.py`, com testes em `tests/test_json_para_md.py`. Os números abaixo valem para a listagem alfabética inteira do RG (p. 12–214, `docs/md/_qa/piloto/rg-todos/`).

1. **Expoentes nos blocos de código.**
   - **Detecção pelo PyMuPDF:** bit de sobrescrito do span, ou corpo menor que 90% do maior da linha com a linha de base acima.
   - **Escrita:** `^` antes da sequência, com parênteses quando ela não é só letras e dígitos (`^(n+1)`).
   - **Resultado:** **1 ocorrência no RG** (`Disp "Area = ",pi*r^2`, no Request). É o único sobrescrito dentro de blocos `code` do RG. Os demais exemplos com potência estão em capturas de tela.
2. **Quebras visuais no código.**
   - **Regra:** a linha é juntada quando a quebra cai dentro de aspas ou de parênteses, colchetes ou chaves abertos. Qualquer aspa alterna o estado, porque o manual às vezes fecha com “ (ex.: `“Area = “`).
   - **Resultado:** **9 junções no RG**. O polynomial do Request ficou `Request "Enter a polynomial in x:",p(x)` e `Disp "Real roots are:",polyRoots(p (x),x)`.
3. **Hífen.**
   - **Conferência no PDF:** todos os hífens de fim de linha dos 7 PDFs são U+002D de palavras compostas (user-defined, floating-point, TI-Nspire, built-in…). Não há hífen discricionário (U+00AD). A única hifenização manual é "eval-uated", no Lua API, que fica como está no PDF.
   - **Causa:** o Docling apagava o hífen ao juntar as linhas.
   - **Nova regra:** o hífen volta sempre.
   - **Resultado:** **32 casos mudaram no RG** (p. 12–214: todos os 32 pares do PDF conferidos, nenhuma forma sem hífen restante), 1 no Writing Lua Scripts e 0 nas 5 páginas do Handheld.
4. **Quebras de linha só na sintaxe e no código.**
   - A restauração da sintaxe agora só vale para:
     - pedaços que começam pelo nome de um verbete, em Calibri-Bold de ~9 pt;
     - uma palavra de bloco sozinha na linha (`Block`, `EndPrgm`).

     O parágrafo "Block can be…" voltou a ser um parágrafo normal.
   - "Note for entering the example: For" + "instructions on…" eram dois itens do Docling. Uma nova regra junta dois pedaços de texto seguidos quando todas estas condições valem:
     - mesma página e coluna;
     - sem espaço vertical entre eles;
     - o primeiro sem pontuação final e o segundo começando com minúscula;
     - nenhum dos dois com `⇒` (forma de sintaxe);
     - não começam pela mesma palavra;
     - o primeiro não termina em número (entrada de índice).
   - **Resultado:** 141 junções no RG, 4 no Writing Lua Scripts e 1 no Handheld, com amostras no log (`amostras_juncao`). Quebras de sintaxe restauradas: 49 blocos no RG (antes 50: deixou de valer para os parágrafos de descrição).
5. A linha que ainda dizia "fora do git" (rg-todos) foi corrigida.

**Conferência depois das correções:**

| Material | A2 (razão de palavras) | A3 | A1 |
|---|---|---|---|
| RG, p. 12–214 | 0,9961 (antes 0,9953) | 205 = 205 | sem falhas |
| Writing Lua Scripts | 0,9934 | — | sem falhas |
| Handheld | 0,9741 | 149 = 149 | sem falhas |

27 testes passando.

## Revisão do piloto (2026-11-23)

Decisões do usuário (registradas no `HANDOFF.md`):
- `--tables` em todos os manuais; no Reference Guide, só depois do teste abaixo;
- restaurar as quebras de linha da sintaxe do RG pelo PyMuPDF;
- o glifo `ICOMSymbols` U+00E0 vai para o arquiteto.

### Reference Guide com `--tables`

**Determinismo:** o RG inteiro foi convertido duas vezes com `--tables` (96,3 s e 95,7 s; 0,33 s/página, contra 0,14 sem tabelas). As saídas são **idênticas byte a byte** (SHA-256 `fe63969eccf0…`). Itens, textos, ordem de leitura, caixas e as 600 imagens são iguais. Log em `docs/md/_qa/tabelas-rg/determinismo.log`.

**O que o modelo de tabelas faz no RG.** São as mesmas 219 regiões de antes. O texto delas passa a ficar dentro das células: os itens de texto caem de 6.593 para 2.657. Classificação em `docs/md/_qa/tabelas-rg/classes.json`; amostras (imagem + markdown) em `docs/md/_qa/tabelas-rg/amostras/`.

| Classe | Regiões | Com `--tables` |
|---|---|---|
| Tabelas de verdade com texto | 88 | 85 com células **idênticas palavra por palavra** ao texto do PDF na região; 3 diferem em 1–5 palavras (p. 182 e 183, a lista de 5 colunas das variáveis `stat.*`, com nomes partidos; p. 274, "systemof") |
| Verbetes inteiros lidos como tabela | 4 (p. 29 ClearAZ, 81 Func, 88 getLangInfo(), 90 getNum()) | o título, "Catalog >", a sintaxe e a descrição viram uma tabela falsa de 2 colunas |
| Índice remissivo (p. 278–290) e sumário (p. 3–4) | 15 (`document_index`) | grade de 4 colunas com células duplicadas ("zeros, cZeros( )" três vezes); sem `--tables`, o índice sai completo |
| Sobre capturas de tela, sem texto | 106 | vazias; inofensivas |
| Texto sobre captura (só "Catalog >") | 6 | tabela 1×1 com "Catalog >" |

Exemplos de tabelas de verdade bem estruturadas: variáveis de saída (`| stat.df | Degrees of freedom of the groups |`, p. 15), constantes (`| _c | Speed of light | 299792458 _m/_s |`, p. 266), mensagens de erro (p. 267–274).

**Proposta para o RG:** conversão híbrida (aprovada em 2026-11-23 e estendida a todos os manuais; ver a seção seguinte).
1. O JSON principal do RG continua o **sem tabelas** (como hoje): texto completo, verbetes intactos, índice correto.
2. Uma segunda conversão com `--tables` (determinística, 96 s), registrada no manifesto como `reference-guide-tables.json`, entra **só** para dar estrutura às regiões que passam neste filtro:
   - rótulo `table` (não `document_index`);
   - pelo menos 2 linhas e 2 colunas;
   - nenhum título de verbete dentro;
   - não coincide com uma captura de tela;
   - palavras das células iguais às palavras do PDF na região.

   Hoje passam 85 regiões. Nelas, a tabela markdown substitui o texto achatado. Nas demais (os 4 verbetes, o índice, o sumário, as capturas e as 3 com diferença de palavras), fica o texto achatado da conversão sem tabelas.
3. **Alternativas que não recomendo:**
   - só sem tabelas, que perde a estrutura de 85 tabelas úteis (variáveis `stat.*`, constantes, códigos de erro);
   - `--tables` puro, que transforma 4 verbetes em tabelas falsas e embaralha o índice.

### Conversão híbrida (aprovada em 2026-11-23, em todos os manuais)

- **Funcionamento:** cada manual tem o JSON principal sem tabelas e um JSON com `--tables` (`docs/md/_docling/<manual>-tables.json`, no manifesto).
- **Onde está implementada:** `json_para_md.py` (`Manual._tabelas`) troca o texto achatado de cada região aceita pela tabela markdown.
  - Teclas e símbolos das células são trocados pela posição, como no resto do texto: no RG, 67 glifos e 67 trocas dentro das tabelas aceitas, sem divergências.
  - As imagens que caem numa célula entram nela (por exemplo, os 9 ícones da barra de ferramentas do Writing Lua Scripts).
- **Determinismo:** terceira execução do RG com `--tables`, mesmo SHA-256 (`fe63969eccf0…`).
- **Resultado no piloto:** 41 verbetes do RG agora têm tabelas estruturadas. As métricas não mudaram:

  | Material | A2 | A3 |
  |---|---|---|
  | RG, p. 12–214 | 0,995 | 205 = 205 |
  | Writing Lua Scripts | 0,993 | sem glifos |
  | Handheld (5 p.) | 0,974 | 149 = 149 |

- **Limites:**
  - No Handheld, as tabelas de atalhos (p. 16 e 17) e a de 3 colunas da p. 30 não foram detectadas como tabela pelo Docling, nem com `--tables` (nas p. 16 e 17, ele as marca como `picture`). Ficam como texto, legíveis em pares rótulo / teclas.
  - No RG, o motivo "não é grade ≥ 2×2" cobre sobretudo as regiões sobre capturas de tela (0×0) e as caixas "Catalog >" (1×1). O filtro para no primeiro critério que falha.

### Tabelas aceitas e rejeitadas (conversão híbrida, filtro de `tools/convert/filtro_tabelas.py`)

Uma tabela do JSON com `--tables` só substitui o texto achatado se passar nos critérios, nesta ordem:
1. rótulo `table`;
2. grade de pelo menos 2×2;
3. nenhum título de verbete (RG) ou de seção do outline dentro;
4. fora de captura de tela;
5. palavras das células iguais às do PDF na região.

O motivo listado é o primeiro critério que falhou. Uma tabela rejeitada fica como texto, vindo do JSON sem tabelas.

| Manual | Regiões | Aceitas | Rejeitadas |
|---|---|---|---|
| Reference Guide (p. 1–290, conversão inteira) | 219 | 85 | 134 |
| Writing Lua Scripts Guide (inteiro) | 4 | 3 | 1 |
| Handheld Guidebook (p. 8, 16, 17, 30, 42) | 1 | 1 | 0 |
| Program Editor Guidebook (inteiro, JSON do benchmark) | 4 | 3 | 1 |

#### Reference Guide (p. 1–290, conversão inteira)

**Aceitas (85):** p. 14 (3×2); p. 15 (11×2); p. 15 (9×2); p. 16 (7×2); p. 16 (6×2); p. 16 (6×2); p. 16 (6×2); p. 17 (5×2); p. 27 (2×2); p. 28 (5×2); p. 28 (3×2); p. 29 (3×2); p. 46 (8×2); p. 58 (10×2); p. 59 (12×3); p. 59 (8×2); p. 72 (10×2); p. 76 (6×2); p. 81 (8×2); p. 85 (14×3); p. 86 (21×3); p. 87 (15×3); p. 88 (4×3); p. 88 (2×3); p. 90 (9×3); p. 103 (9×2); p. 104 (9×2); p. 105 (7×2); p. 105 (5×2); p. 105 (6×2); p. 106 (3×2); p. 106 (6×2); p. 107 (6×2); p. 110 (10×2); p. 113 (7×2); p. 114 (7×2); p. 118 (7×2); p. 121 (6×2); p. 122 (12×2); p. 122 (6×2); p. 123 (18×2); p. 133 (13×2); p. 141 (7×2); p. 142 (4×2); p. 146 (7×2); p. 146 (2×2); p. 147 (7×2); p. 168 (9×3); p. 175 (7×2); p. 193 (2×2); p. 194 (6×2); p. 194 (9×2); p. 198 (7×2); p. 198 (5×2); p. 199 (4×2); p. 200 (9×3); p. 201 (12×2); p. 202 (15×2); p. 210 (7×2); p. 210 (5×2); p. 211 (8×2); p. 211 (3×2); p. 212 (6×2); p. 212 (6×2); p. 213 (6×2); p. 213 (7×2); p. 214 (6×2); p. 242 (4×2); p. 244 (4×2); p. 259 (19×2); p. 259 (2×2); p. 260 (12×2); p. 261 (19×2); p. 263 (6×2); p. 264 (7×2); p. 266 (26×3); p. 267 (15×2); p. 268 (18×2); p. 269 (21×2); p. 270 (24×2); p. 271 (19×2); p. 272 (19×2); p. 273 (8×2); p. 275 (16×2); p. 276 (11×2)

**Rejeitadas (134):**

| Página | Grade | Caixa (pt) | Motivo |
|---|---|---|---|
| 3 | 37×2 | 27, 63, 350, 469 | sumário ou índice (document_index) |
| 4 | 11×2 | 27, 31, 350, 218 | sumário ou índice (document_index) |
| 12 | 0×0 | 195, 126, 332, 191 | não é grade ≥ 2×2 (0×0) |
| 12 | 0×0 | 195, 298, 331, 441 | não é grade ≥ 2×2 (0×0) |
| 20 | 0×0 | 195, 239, 333, 336 | não é grade ≥ 2×2 (0×0) |
| 21 | 0×0 | 195, 69, 332, 177 | não é grade ≥ 2×2 (0×0) |
| 21 | 0×0 | 195, 468, 332, 493 | não é grade ≥ 2×2 (0×0) |
| 27 | 0×0 | 195, 39, 331, 62 | não é grade ≥ 2×2 (0×0) |
| 27 | 0×0 | 195, 132, 332, 212 | não é grade ≥ 2×2 (0×0) |
| 29 | 5×2 | 30, 240, 349, 310 | contém título de verbete |
| 30 | 0×0 | 195, 115, 332, 181 | não é grade ≥ 2×2 (0×0) |
| 32 | 0×0 | 195, 413, 331, 478 | não é grade ≥ 2×2 (0×0) |
| 33 | 0×0 | 195, 172, 332, 245 | não é grade ≥ 2×2 (0×0) |
| 49 | 0×0 | 195, 463, 332, 514 | não é grade ≥ 2×2 (0×0) |
| 51 | 0×0 | 195, 154, 331, 225 | não é grade ≥ 2×2 (0×0) |
| 51 | 0×0 | 195, 368, 332, 451 | não é grade ≥ 2×2 (0×0) |
| 53 | 0×0 | 195, 284, 332, 336 | não é grade ≥ 2×2 (0×0) |
| 53 | 0×0 | 195, 388, 332, 486 | não é grade ≥ 2×2 (0×0) |
| 55 | 0×0 | 206, 164, 343, 200 | não é grade ≥ 2×2 (0×0) |
| 57 | 0×0 | 195, 71, 331, 117 | não é grade ≥ 2×2 (0×0) |
| 57 | 0×0 | 195, 318, 332, 459 | não é grade ≥ 2×2 (0×0) |
| 62 | 0×0 | 195, 340, 332, 397 | não é grade ≥ 2×2 (0×0) |
| 73 | 0×0 | 196, 69, 331, 152 | não é grade ≥ 2×2 (0×0) |
| 73 | 0×0 | 195, 203, 332, 261 | não é grade ≥ 2×2 (0×0) |
| 76 | 0×0 | 195, 156, 331, 168 | não é grade ≥ 2×2 (0×0) |
| 78 | 0×0 | 195, 274, 331, 347 | não é grade ≥ 2×2 (0×0) |
| 79 | 0×0 | 195, 182, 331, 208 | não é grade ≥ 2×2 (0×0) |
| 81 | 2×2 | 29, 472, 348, 507 | contém título de verbete |
| 88 | 3×2 | 27, 365, 349, 447 | contém título de verbete |
| 89 | 0×0 | 195, 195, 332, 296 | não é grade ≥ 2×2 (0×0) |
| 90 | 3×2 | 28, 336, 349, 421 | contém título de verbete |
| 91 | 0×0 | 195, 141, 332, 220 | não é grade ≥ 2×2 (0×0) |
| 93 | 0×0 | 195, 68, 331, 111 | não é grade ≥ 2×2 (0×0) |
| 93 | 0×0 | 195, 159, 332, 225 | não é grade ≥ 2×2 (0×0) |
| 93 | 0×0 | 195, 394, 331, 488 | não é grade ≥ 2×2 (0×0) |
| 94 | 0×0 | 195, 174, 331, 206 | não é grade ≥ 2×2 (0×0) |
| 95 | 1×1 | 194, 172, 346, 225 | não é grade ≥ 2×2 (1×1) |
| 96 | 0×0 | 196, 39, 331, 62 | não é grade ≥ 2×2 (0×0) |
| 96 | 0×0 | 195, 214, 331, 241 | não é grade ≥ 2×2 (0×0) |
| 96 | 0×0 | 195, 370, 332, 407 | não é grade ≥ 2×2 (0×0) |
| 100 | 0×0 | 195, 86, 331, 111 | não é grade ≥ 2×2 (0×0) |
| 100 | 0×0 | 195, 153, 332, 236 | não é grade ≥ 2×2 (0×0) |
| 100 | 0×0 | 194, 340, 332, 376 | não é grade ≥ 2×2 (0×0) |
| 101 | 0×0 | 195, 439, 331, 451 | não é grade ≥ 2×2 (0×0) |
| 110 | 0×0 | 195, 347, 332, 380 | não é grade ≥ 2×2 (0×0) |
| 111 | 0×0 | 195, 40, 332, 141 | não é grade ≥ 2×2 (0×0) |
| 111 | 0×0 | 195, 233, 332, 295 | não é grade ≥ 2×2 (0×0) |
| 114 | 0×0 | 195, 393, 332, 425 | não é grade ≥ 2×2 (0×0) |
| 115 | 0×0 | 195, 38, 332, 198 | não é grade ≥ 2×2 (0×0) |
| 116 | 1×1 | 195, 39, 331, 63 | não é grade ≥ 2×2 (1×1) |
| 116 | 0×0 | 195, 295, 331, 333 | não é grade ≥ 2×2 (0×0) |
| 118 | 0×0 | 195, 276, 331, 323 | não é grade ≥ 2×2 (0×0) |
| 118 | 0×0 | 195, 408, 331, 459 | não é grade ≥ 2×2 (0×0) |
| 120 | 1×1 | 194, 197, 345, 286 | não é grade ≥ 2×2 (1×1) |
| 124 | 0×0 | 195, 111, 332, 165 | não é grade ≥ 2×2 (0×0) |
| 124 | 0×0 | 195, 309, 342, 398 | não é grade ≥ 2×2 (0×0) |
| 125 | 0×0 | 195, 176, 331, 218 | não é grade ≥ 2×2 (0×0) |
| 127 | 0×0 | 194, 471, 332, 498 | não é grade ≥ 2×2 (0×0) |
| 128 | 0×0 | 194, 137, 332, 192 | não é grade ≥ 2×2 (0×0) |
| 128 | 0×0 | 194, 344, 332, 428 | não é grade ≥ 2×2 (0×0) |
| 129 | 1×1 | 194, 22, 345, 118 | não é grade ≥ 2×2 (1×1) |
| 130 | 0×0 | 195, 63, 332, 113 | não é grade ≥ 2×2 (0×0) |
| 130 | 0×0 | 195, 265, 332, 346 | não é grade ≥ 2×2 (0×0) |
| 131 | 0×0 | 195, 409, 332, 454 | não é grade ≥ 2×2 (0×0) |
| 134 | 0×0 | 195, 39, 332, 123 | não é grade ≥ 2×2 (0×0) |
| 135 | 0×0 | 195, 39, 331, 87 | não é grade ≥ 2×2 (0×0) |
| 136 | 0×0 | 195, 266, 332, 312 | não é grade ≥ 2×2 (0×0) |
| 140 | 0×0 | 195, 233, 332, 278 | não é grade ≥ 2×2 (0×0) |
| 142 | 0×0 | 195, 166, 332, 363 | não é grade ≥ 2×2 (0×0) |
| 143 | 0×0 | 195, 39, 332, 76 | não é grade ≥ 2×2 (0×0) |
| 143 | 0×0 | 195, 248, 332, 293 | não é grade ≥ 2×2 (0×0) |
| 144 | 0×0 | 195, 40, 331, 111 | não é grade ≥ 2×2 (0×0) |
| 144 | 0×0 | 195, 193, 331, 306 | não é grade ≥ 2×2 (0×0) |
| 149 | 0×0 | 195, 408, 331, 447 | não é grade ≥ 2×2 (0×0) |
| 150 | 0×0 | 195, 107, 332, 133 | não é grade ≥ 2×2 (0×0) |
| 150 | 0×0 | 195, 340, 332, 366 | não é grade ≥ 2×2 (0×0) |
| 150 | 1×1 | 194, 425, 348, 479 | não é grade ≥ 2×2 (1×1) |
| 154 | 0×0 | 195, 39, 331, 109 | não é grade ≥ 2×2 (0×0) |
| 158 | 1×1 | 193, 387, 345, 462 | não é grade ≥ 2×2 (1×1) |
| 159 | 0×0 | 202, 376, 338, 415 | não é grade ≥ 2×2 (0×0) |
| 159 | 0×0 | 202, 457, 338, 494 | não é grade ≥ 2×2 (0×0) |
| 167 | 0×0 | 195, 295, 332, 401 | não é grade ≥ 2×2 (0×0) |
| 169 | 0×0 | 202, 121, 338, 156 | não é grade ≥ 2×2 (0×0) |
| 170 | 0×0 | 201, 72, 338, 108 | não é grade ≥ 2×2 (0×0) |
| 172 | 0×0 | 195, 227, 331, 300 | não é grade ≥ 2×2 (0×0) |
| 172 | 0×0 | 195, 333, 331, 357 | não é grade ≥ 2×2 (0×0) |
| 172 | 0×0 | 195, 390, 331, 439 | não é grade ≥ 2×2 (0×0) |
| 177 | 0×0 | 195, 39, 331, 62 | não é grade ≥ 2×2 (0×0) |
| 179 | 0×0 | 195, 395, 332, 482 | não é grade ≥ 2×2 (0×0) |
| 182 | 0×0 | 194, 38, 332, 219 | não é grade ≥ 2×2 (0×0) |
| 182 | 22×5 | 34, 249, 342, 509 | palavras diferentes do PDF (faltam 5, sobram 0 de 217) |
| 183 | 4×5 | 34, 27, 327, 81 | palavras diferentes do PDF (faltam 2, sobram 0 de 37) |
| 185 | 0×0 | 195, 40, 332, 139 | não é grade ≥ 2×2 (0×0) |
| 186 | 0×0 | 195, 38, 332, 90 | não é grade ≥ 2×2 (0×0) |
| 189 | 0×0 | 194, 241, 332, 333 | não é grade ≥ 2×2 (0×0) |
| 189 | 0×0 | 195, 409, 332, 435 | não é grade ≥ 2×2 (0×0) |
| 195 | 0×0 | 195, 39, 331, 86 | não é grade ≥ 2×2 (0×0) |
| 195 | 0×0 | 195, 266, 332, 325 | não é grade ≥ 2×2 (0×0) |
| 203 | 0×0 | 195, 40, 332, 141 | não é grade ≥ 2×2 (0×0) |
| 203 | 0×0 | 195, 199, 331, 234 | não é grade ≥ 2×2 (0×0) |
| 203 | 1×1 | 195, 381, 331, 463 | não é grade ≥ 2×2 (1×1) |
| 206 | 0×0 | 195, 72, 331, 119 | não é grade ≥ 2×2 (0×0) |
| 206 | 0×0 | 195, 364, 331, 387 | não é grade ≥ 2×2 (0×0) |
| 215 | 0×0 | 195, 75, 332, 138 | não é grade ≥ 2×2 (0×0) |
| 215 | 0×0 | 195, 245, 331, 271 | não é grade ≥ 2×2 (0×0) |
| 215 | 1×1 | 195, 303, 331, 326 | não é grade ≥ 2×2 (1×1) |
| 216 | 0×0 | 195, 110, 331, 135 | não é grade ≥ 2×2 (0×0) |
| 216 | 0×0 | 195, 178, 331, 201 | não é grade ≥ 2×2 (0×0) |
| 216 | 0×0 | 195, 346, 332, 372 | não é grade ≥ 2×2 (0×0) |
| 217 | 0×0 | 195, 99, 331, 156 | não é grade ≥ 2×2 (0×0) |
| 217 | 1×1 | 195, 334, 331, 383 | não é grade ≥ 2×2 (1×1) |
| 217 | 0×0 | 195, 402, 331, 425 | não é grade ≥ 2×2 (0×0) |
| 225 | 0×0 | 194, 42, 332, 123 | não é grade ≥ 2×2 (0×0) |
| 227 | 0×0 | 195, 342, 331, 394 | não é grade ≥ 2×2 (0×0) |
| 233 | 0×0 | 195, 41, 331, 78 | não é grade ≥ 2×2 (0×0) |
| 234 | 0×0 | 195, 283, 331, 318 | não é grade ≥ 2×2 (0×0) |
| 257 | 0×0 | 195, 433, 332, 497 | não é grade ≥ 2×2 (0×0) |
| 258 | 0×0 | 194, 38, 332, 199 | não é grade ≥ 2×2 (0×0) |
| 258 | 0×0 | 195, 218, 332, 312 | não é grade ≥ 2×2 (0×0) |
| 258 | 0×0 | 195, 331, 332, 402 | não é grade ≥ 2×2 (0×0) |
| 274 | 10×2 | 28, 21, 350, 405 | palavras diferentes do PDF (faltam 2, sobram 1 de 152) |
| 278 | 28×4 | 27, 48, 350, 505 | sumário ou índice (document_index) |
| 279 | 44×4 | 27, 31, 351, 508 | sumário ou índice (document_index) |
| 280 | 46×4 | 27, 29, 351, 511 | sumário ou índice (document_index) |
| 281 | 49×4 | 28, 28, 351, 505 | sumário ou índice (document_index) |
| 282 | 47×4 | 28, 29, 351, 512 | sumário ou índice (document_index) |
| 283 | 46×4 | 27, 29, 351, 511 | sumário ou índice (document_index) |
| 284 | 47×4 | 28, 29, 350, 507 | sumário ou índice (document_index) |
| 285 | 48×4 | 28, 29, 351, 512 | sumário ou índice (document_index) |
| 286 | 47×4 | 28, 30, 351, 513 | sumário ou índice (document_index) |
| 287 | 49×4 | 27, 30, 351, 513 | sumário ou índice (document_index) |
| 288 | 43×4 | 27, 29, 350, 508 | sumário ou índice (document_index) |
| 289 | 48×4 | 28, 28, 351, 508 | sumário ou índice (document_index) |
| 290 | 18×2 | 28, 48, 181, 287 | sumário ou índice (document_index) |

#### Writing Lua Scripts Guide (inteiro)

**Aceitas (3):** p. 5 (10×3); p. 5 (3×2); p. 6 (4×2)

**Rejeitadas (1):**

| Página | Grade | Caixa (pt) | Motivo |
|---|---|---|---|
| 3 | 19×2 | 71, 129, 540, 373 | sumário ou índice (document_index) |

#### Handheld Guidebook (p. 8, 16, 17, 30, 42)

**Aceitas (1):** p. 8 (4×4)

**Rejeitadas:** nenhuma.

#### Program Editor Guidebook (inteiro, JSON do benchmark)

**Aceitas (3):** p. 29 (3×2); p. 30 (2×2); p. 31 (3×2)

**Rejeitadas (1):**

| Página | Grade | Caixa (pt) | Motivo |
|---|---|---|---|
| 3 | 23×1 | 28, 62, 350, 330 | sumário ou índice (document_index) |

### Quebras de linha da sintaxe do RG (aprovado e implementado)

`json_para_md.py` (`linhas_logicas_sintaxe`, `Manual.quebras_sintaxe_rg`). Para cada pedaço da coluna esquerda que começa em Calibri-Bold de ~9 pt (a fonte da sintaxe) ou por uma palavra de bloco, as linhas do PDF viram linhas lógicas. A linha nova começa quando:
- muda o recuo (> 3 pt): `Block` recuado, `EndPrgm` de volta;
- a linha começa com a mesma palavra da primeira (nova forma: `Define…`, `nSolve(…`);
- a linha começa com uma palavra de bloco (`Func`, `EndFunc`, `Prgm`, `Then`…).

Senão, é a continuação de uma sintaxe longa que quebrou na coluna, e é juntada com espaço. Por isso, `nSolve(Equation,Var` / `[=Guess],lowBound)` continua numa linha só, e as frases de controle 1–3 continuam achadas por grep. As quebras saem como quebra forçada do markdown (dois espaços no fim da linha).

**Resultado no RG (p. 12–214):** 50 blocos restaurados; 2 não restaurados (p. 67 `eval`, p. 197 `tTest`), porque a contagem de caracteres não bateu com o texto do Docling, e eles ficaram como estavam. Exemplo (verbete Define):

```
Define Var = Expression
Define Function(Param1, Param2, ...) = Expression
…
Define Program(Param1, Param2, ...) =
Prgm
Block
EndPrgm
```

A2 do RG inalterado (0,995). Testes: 21 passando.

### Glifo `ICOMSymbols` U+00E0

Os recortes (glifo a 1200 dpi, linha e contexto, nos dois manuais) e as verificações feitas estão em `docs/referencia/glifo-icomsymbols-U00E0/LEIA-ME.md`, para o arquiteto. A fonte embutida não tem nomes de glifo. O desenho é uma barra reta e fina; a transcrição continua `∕` até a resposta.

## Piloto (fase 2), 2026-11-23

Material do piloto:
- **Writing Lua Scripts Guide**, inteiro (10 p.), em `docs/md/writing-lua-scripts/`.
- **Reference Guide**: os verbetes Define, nSolve(), Request, Local e DelVar, em `docs/md/reference-guide/entries/`. Para as métricas por página fazerem sentido, gerei também **todos os 335 verbetes** da listagem alfabética (p. 12–214) em `docs/md/_qa/piloto/rg-todos/` (versionado como todo o `docs/`, mas fora da consulta).
- **Handheld Guidebook**, p. 8, 16, 17, 30 e **42** (a da pergunta 9), em `docs/md/_qa/piloto/handheld/` (versionado como todo o `docs/`; vira seção na fase 3).

### Ferramentas criadas (`tools/convert/`)

| Arquivo | Função |
|---|---|
| `inventario.py` | Fase 1 (inventário). |
| `docling_json.py` | Agora grava `manifest.json` na pasta de saída e pula o manual se o hash do PDF e as opções baterem (`--force` refaz). |
| `teclas.py` | Troca glifos por token **pela posição**, com o método aprovado (`coord_origin` lida de cada caixa, todas as entradas de `prov`, glifo atribuído ao item de texto mais interno, alinhamento por caractere). Testes em `tests/test_teclas.py`. |
| `keymap_recortes.py`, `keymap_md.py`, `keymap_dados.json` | Recortes, identificação visual e `docs/md/keymap.md`. |
| `json_para_md.py` | JSON do Docling → trechos com YAML, marcadores de página, imagens, ícones, índices. Testes em `tests/test_json_para_md.py`. |
| `icones_dados.json` | Ícones repetidos → texto. |
| `transcricoes/<manual>.json` | Transcrições dos exemplos, imagem a imagem. |
| `tabelas.py` | Análise das regiões `table`. |
| `metricas.py` | Critérios A1–A4. |
| `comparar_pymupdf.py` | Comparação com a extração simples do PyMuPDF. |

`converter.py` (o orquestrador de todos os manuais) ainda não existe; no piloto, rodei o `docling_json.py` manual a manual. Ele entra na fase 3.

`uv run pytest -q`: 18 testes passando.

### Docling: execuções e determinismo

CPU, `layout_batch_size=4`, um processo por vez, `caffeinate -dimsu`, Mac na tomada.

| Execução | Páginas | Tempo |
|---|---|---|
| Writing Lua Scripts | 10 | 5,3 s |
| Reference Guide, execução A | 290 | 40,2 s |
| Reference Guide, execução B | 290 | 40,0 s |
| Handheld, 5 páginas avulsas (uma execução por página) | 1 cada | ~3,9 s cada (quase tudo é carga dos modelos) |

**Teste de determinismo (Reference Guide inteiro, A × B, `comparar_json.py`):** arquivo **idêntico byte a byte** (SHA-256 `c935065513f1…` nos dois). Itens por tipo, textos, ordem de leitura, caixas e as 600 imagens são iguais. Não foi preciso repetir com `layout_batch_size=1`; o padrão continua 4. Log em `docs/md/_qa/piloto/docling-piloto.log`.

O Reference Guide roda a 0,14 s/página. A conversão completa dos 7 manuais pelo Docling deve ficar em poucos minutos.

### Problemas do Docling encontrados e corrigidos no gerador

1. **Textos dentro de regiões `picture` sumiam.** O `iterate_items` não entra nos filhos de `picture` por padrão. No RG, eram **432 de 8.659 textos**, entre eles o "Catalog >" de vários verbetes. Correção: `traverse_pictures=True`.

   Isso também explica o "3 tabelas" do benchmark contra 4 em `doc.tables`: a quarta é o sumário da p. 3, com rótulo `document_index`.
2. **Itens `formula` vêm com `text` vazio**; o conteúdo fica em `orig`. Agora uso `orig`.
3. **A nota da coluna direita entrava no meio da sintaxe** (armadilha 3). Exemplo: o item do nSolve tem duas caixas (`prov`), uma em cada coluna, com `charspan`. Cada caixa vira um pedaço, e cada pedaço vai para a sua coluna. Hoje "Note: If there are multiple solutions…" sai separada, na coluna direita do verbete.
4. **Aspas curvas:** o Docling troca `“ ”` por `"`. O alinhamento das teclas normaliza isso (era o motivo de 6 divergências).
5. **Código sem quebras de linha:** o Docling junta as linhas dos blocos `code`. As quebras são restauradas pelas linhas do PyMuPDF, contando os caracteres não brancos. Em 7 blocos a contagem não bateu, e eles ficaram como estão, registrados no log.
6. **Regiões `picture` sobre texto** (tabela de atalhos, lista de teclas, um glifo `ctrl`): 57 no RG e 4 no Handheld. Não viram imagem, porque o texto delas já foi extraído.

### Teclas e keymap (A3)

- **144 pares** (fonte, caractere) identificados um a um, olhando os recortes; detalhes em `docs/md/keymap.md`.
- **94 pares** aparecem em mais de um manual e foram conferidos em todos: o desenho é o mesmo.
- As hipóteses da tarefa se confirmaram: `/`=ctrl, `b`=menu, `~`=doc, `·`=enter, `c`=home/on, `g`=shift.
- Além das teclas, o keymap cobre:
  - ícones (cursores, mão, ponteiro ocupado);
  - números de chamada ❶–❼;
  - símbolos das fontes `ICOMSymbols`, `ICOM2Symbols`, `TI84KeySymbols`, `ATHENA01` e `Symbol`: x̄, ȳ, p̂, σ, μ, ⌘, ▲▼◀▶, ≤ ≥ ≠ etc. Sem isso, `stat.x̄` sairia como `stat.v`.
- **Resultado:** glifos achados pelo PyMuPDF = trocas feitas, em todas as páginas.

  | Material | Glifos | Trocas | Divergências |
  |---|---|---|---|
  | Reference Guide inteiro | 354 | 354 | 0 |
  | Handheld, 5 páginas | 149 | 149 | 0 |
  | Writing Lua Scripts | 0 | 0 | 0 (não usa fontes de tecla) |

  Nenhum glifo ficou sem identificação.
- **Pergunta 9:** a p. 42 sai como `To access a context-sensitive menu from an application, press [ctrl] [menu].`
- **Pendência visual:** `ICOMSymbols` `à` foi transcrito como `∕` (barra fina). Pode ser um ângulo mal desenhado.

### Regiões `table` (etapa 2.5)

Recortes e dados em `docs/md/_qa/tabelas/<manual>/`.

| Origem | Regiões | Classificação | Palavras perdidas |
|---|---|---|---|
| Program Editor (benchmark) | 3 + sumário | 3 tabelas de verdade, de 2 colunas (p. 29, 30, 31) | 0 |
| Reference Guide | 219 | 105 sobre capturas de tela, sem texto (falsas; inofensivas sem `--tables`); 107 com texto, que misturam tabelas de verdade (variáveis `stat.*`, mensagens de erro, argumentos TVM) e falsos positivos (páginas de índice em colunas); 6 de texto sobre captura; 1 vazia | 5 palavras em 3 regiões, todas em casos que sei explicar |
| Writing Lua Scripts | 4 | tabelas de verdade (barra de ferramentas, Tools panel) | 0 |
| Handheld (5 p.) | 1 + 4 marcadas como `picture` | tabelas de verdade (atalhos, Analyze Graph) | 0 |

- **Sem `--tables`, o texto sai inteiro, mas achatado.** Uma linha por célula, na ordem de leitura. É legível nas tabelas de 2 colunas (rótulo → teclas). Na de 3 colunas do Handheld (p. 30, non-CAS × CAS), fica ambíguo.
- **Teste com `--tables` no Program Editor:** as 3 tabelas viram tabelas markdown corretas (`| Command | Description |`). O tempo foi de 8,7 s, contra 8,1 s. O sumário (`document_index`) perde a coluna de páginas.
- **Proposta (decisão sua):**
  - ligar `--tables` no Program Editor, no Writing Lua Scripts, no Handheld, no Student Software, no Python e no Lua API;
  - no Reference Guide, testar na fase 3 e comparar, por causa dos falsos positivos nos índices e nas capturas de tela.

  O gerador ainda não escreve tabelas com células. Isso entra na fase 3 se você aprovar.

### Critérios

| Critério | Writing Lua Scripts | Handheld (5 p.) | RG, p. 12–214 (335 verbetes) |
|---|---|---|---|
| A1 cobertura | 10/10 páginas com marcador; 0 links quebrados; todo trecho no índice | 5/5 | 203/203; 0 links quebrados |
| A1b tamanho | 1,5–4,0 KB; nenhum fora | 2 páginas com menos de 1 KB (só uma tabela cada) | 174 verbetes com menos de 1 KB, por causa da regra "um arquivo por verbete" (verbetes curtos e de alias, como `deltaList()` → "See ΔList()"); nenhum acima de 25 KB |
| A2 razão total | 0,993 | 0,974 | 0,995 |
| A2 páginas fora de 0,97–1,05 | p. 10 (0,96): o rodapé "Writing Lua Scripts", descartado, fica acima do corte de 45 pt da métrica | p. 16 e 30 (0,97 e 0,95): as teclas viraram tokens, e o pdftotext junta as letras dos glifos em palavras (`b61` = menu 6 1) | p. 194, 211 e 214 (~0,96–0,97): `stat.x̄1` (antes `stat.v1`) se parte na contagem por causa do acento combinante, e o título de continuação repetido no topo da página não entra |
| A3 | 0 glifos | 149 = 149 | 205 = 205 nas p. 12–214 (354 = 354 no RG inteiro) |
| A4 | 22 colocações, 20 imagens únicas, todas citadas | 1 imagem citada | 530 imagens das p. 12–214, **todas citadas**; ícones trocados por texto: 474 (447 `[Catalog]`, 20 `[templates]`, mais `[∫Σ]` e `[≈]`); 11 figuras vetoriais renderizadas (a conferir na fase 3) |

- **A4, exemplos:** 10 imagens transcritas, que são todas as dos 5 verbetes do piloto. Elas aparecem em 11 links, porque o verbete `Loop` reaproveita o bitmap do exemplo do `Local` e herda a transcrição. As outras 530 citações de imagem das p. 12–214 (541 links para 530 bitmaps únicos) estão marcadas como "não transcrito".
- **Imagens de código no Writing Lua Scripts:** não há. Os 2 programas do guia são texto no PDF (itens `code`) e saem como bloco de código. A armadilha 5 não se aplica a esse guia.
- **Contagem do RG:** o RG tem 1.184 colocações de bitmap e 697 bitmaps únicos. A estimativa de ~1.650 imagens da tarefa não se confirma.
- **Convenção das transcrições:**
  - uma linha por entrada da tela, e o resultado depois de ` ⇢ `;
  - continuação de Func/Prgm recuada;
  - `⁻` para o negativo da TI, `·` para a multiplicação e `^` para potências.

  As caixas de diálogo do Request foram descritas, e não programadas.

**A5, perguntas cobertas pelo piloto:**

| # | Arquivo | Página | Linha encontrada |
|---|---|---|---|
| 1 | `reference-guide/entries/nsolve.md` | 131 | `nSolve(Equation,Var [=Guess],lowBound,upBound) ⇒ number or error_string` (e as outras 2 formas, linhas 16 e 18) |
| 2 | `reference-guide/entries/request.md` | 154 | `Request promptString, var[, DispFlag [, statusVar]]` |
| 3 | `reference-guide/entries/delvar.md` | 53 | `Deletes the specified variable or variable group from memory.` |
| 9 | `_qa/piloto/handheld/handheld-guidebook-p0042.md` | 42 | `- To access a context-sensitive menu from an application, press [ctrl] [menu].` |
| 11 | `writing-lua-scripts/inserting-new-scripts.md` | 6 | `2. Click Insert > Script Editor > Insert Script.` |
| 11 | `writing-lua-scripts/setting-minimum-api-level.md` | 8 | "…are not saved until you save the document…" |

**A6, conferência visual das páginas do piloto** (imagens em `docs/md/_qa/piloto/a6/`):

| Página | Resultado |
|---|---|
| RG p. 131 (nSolve) | Fiel. As 3 formas de sintaxe estão inteiras, e a nota da coluna direita saiu da sintaxe. |
| RG p. 53 | Achei e corrigi um erro: o alias "See ΔtmpCnv(), page 191." caía no verbete anterior, porque a coluna direita começa acima da linha do título na barra cinza. A atribuição agora é pelo centro vertical. Fica uma limitação: o Docling junta as linhas da sintaxe ("Define LibPub Var = Expression Define LibPub Function(…) =" num parágrafo só). |
| Handheld p. 17 | Fiel, com as teclas corretas. A tabela sai achatada em pares rótulo / teclas. |
| Handheld p. 30 | Fiel. A tabela de 3 colunas fica ambígua sem `--tables`. |
| Lua p. 6 | Fiel: passos numerados, notas e subtítulos nos níveis do outline. |

A amostra de 10 páginas sorteadas fica para a fase 3, com todos os manuais convertidos.

### Docling × PyMuPDF (5 páginas difíceis: RG p. 52, 53 e 131; Handheld p. 8 e 42)

| Página | pdftotext | Docling (markdown) | PyMuPDF |
|---|---|---|---|
| RG p. 131 | 185 | 184 | 185 |
| RG p. 53 | 144 | 142 | 144 |
| RG p. 52 | 154 | 153 | 154 |
| Handheld p. 8 | 230 | 227 | 227 |
| Handheld p. 42 | 145 | 145 | 145 |

- **PyMuPDF simples:** mantém as quebras de linha da sintaxe (Prgm / Block / EndPrgm). Por outro lado:
  - deixa os glifos crus ("press / b", "Ÿ");
  - não tem estrutura (títulos, listas, código);
  - não separa verbetes nem posiciona imagens.
- **Docling com as correções acima:** ganha em tudo isso. Perde só as quebras de linha dentro dos itens.
- **Veredito:** nenhum tipo de página justifica trocar de extrator.
- **Proposta:** restaurar as quebras de linha das linhas de sintaxe do RG a partir do PyMuPDF. O risco é que uma sintaxe longa quebrada em duas linhas (`nSolve(Equation,Var` / `[=Guess],lowBound)`) é indistinguível de duas formas de sintaxe. Por isso, não implementei sem a sua decisão.

### Uso privado (U+E000–U+F8FF)

Nenhum caractere em nenhum dos 7 PDFs.

### Pendências e propostas para a fase 3

1. Decidir `--tables` por manual (ver acima) e, se aprovado, escrever as tabelas com células no gerador.
2. Decidir sobre as quebras de linha da sintaxe do RG.
3. Capítulos não alfabéticos do RG: Expression Templates, Symbols (entradas como `+`), Draw Commands, Error Codes e Index. Ainda não estão divididos em trechos. Os verbetes de Symbols e Draw Commands usam o mesmo layout e devem entrar como verbetes. Error Codes, Constants e Index entram como seções.
4. Conferir as 11 figuras vetoriais renderizadas no RG (`*_v*.png`).
5. `ICOMSymbols` `à` (`∕` ou ângulo?).
6. O texto de introdução da listagem alfabética está num pseudo-verbete (`_intro-alphabetical-listing.md`), que vai para a pasta de capítulos na fase 3.
7. Ícones inline: `[∫Σ]` na p. 236 e `[Catalog]` nas p. 245–256 ficam no fim do parágrafo, e não na posição exata dentro da frase.
8. Pequenas junções de palavras do próprio Docling ("tomove", na p. 112).

## Inventário (fase 1)

Gerado por `tools/convert/inventario.py` (PyMuPDF). JSON completo em `docs/md/_qa/inventario.json` (versionado como todo o `docs/`).

| Manual | Páginas | Imagens (total / únicas) | Caracteres em fontes de tecla | Fontes de símbolo |
|---|---|---|---|---|
| TI-NspireCAS_Reference_Guide_EN.pdf | 290 | 1181 / 704 | 244 | ICOM2Symbols, ICOMSymbols, SegoeUISymbol, TI84KeySymbols, TINspireKeysCX |
| TI-Nspire_CXII-HH_Guidebook_EN.pdf | 107 | 183 / 144 | 1449 | ICOMSymbols, TINspireKeys, TINspireKeysCX, TINspireKeysTouch |
| TI-Nspire_CX_SS_Guidebook_EN.pdf | 481 | 944 / 722 | 696 | ATHENA01, ICOM2Symbols, ICOMSymbols, SegoeUISymbol, Symbol, TINspireKeys, TINspireKeysCX |
| TI-Nspire_Lua_Scripting_API_Reference_Guide.pdf | 144 | 37 / 37 | 0 | — |
| TI-Nspire_Program_Editor_Guidebook_EN.pdf | 32 | 59 / 59 | 76 | ICOMSymbols, TINspireKeysCX |
| TI-Nspire_Python_Programming_Guidebook_EN.pdf | 60 | 41 / 41 | 81 | ICOMSymbols, TINspireKeysCX |
| TI-Nspire_Writing_Lua_Scripts_Guide.pdf | 10 | 29 / 29 | 0 | SegoeUISymbol |

### TI-NspireCAS_Reference_Guide_EN.pdf

- Páginas: 290
- Imagens: 1181 no total, 704 únicas por hash.
- Imagens mais repetidas (hash: vezes): `b2c9817c09181963`: 218, `988b57f879875188`: 218, `6d660a1142c9c6db`: 19, `d2dfb70cb1485a27`: 6, `5ff3f506b3223497`: 6
- Fontes (caracteres): Calibri (241199), TimesNewRomanPS-ItalicMT (31835), Calibri-Bold (28778), Calibri-Italic (6374), Consolas (2015), TimesNewRomanPSMT (1287), CambriaMath (1181), CourierNewPS-BoldMT (692), Calibri-BoldItalic (351), CourierNewPSMT (325), TINspireKeysCX (244), ICOMSymbols (185), SegoeUISymbol (75), Consolas-Bold (21), ICOM2Symbols (18), Arial-ItalicMT (15), TI84KeySymbols (12), TimesNewRomanPS-BoldMT (11), TimesNewRomanPS-BoldItal (9), Arial-BoldItalicMT (8)
- Amostra: p. 3: Contents Expression Templates 1 Alphabetical Listing 8 A 8 B 17 C 21 D 45 E 59 F 69 G 78 I 89 L 97 M 111 N 119 O 128 P 131 Q 140 R 143 S 158 T 183 U 198 V 199 W 200 X 202 Z 203 Symbols 211 TI-Nspire™CX II - Draw Commands 238 Graphics Programming 238 Graphics Screen 238 Default View and Settings 239 

| Fonte | Caractere | Código | Ocorrências | Páginas de exemplo | Contexto |
|---|---|---|---|---|---|
| ICOM2Symbols | `E` | U+0045 | 18 | 266 | 6.6743E-11 _m3/_kg/_s2 |
| ICOMSymbols | `5` | U+0035 | 24 | 26, 36, 37, 43, 44 | press 5 and then use 7 and 8 to move the |
| ICOMSymbols | `7` | U+0037 | 24 | 26, 36, 37, 43, 44 | press 5 and then use 7 and 8 to move the |
| ICOMSymbols | `8` | U+0038 | 24 | 26, 36, 37, 43, 44 | press 5 and then use 7 and 8 to move the |
| ICOMSymbols | `H` | U+0048 | 1 | 266 | _H0 |
| ICOMSymbols | `f` | U+0066 | 1 | 266 | _f0 |
| ICOMSymbols | `m` | U+006D | 3 | 266 | _m0 |
| ICOMSymbols | `s` | U+0073 | 1 | 266 | _s |
| ICOMSymbols | `v` | U+0076 | 29 | 133, 182, 193, 194, 197 | stat.v |
| ICOMSymbols | `w` | U+0077 | 3 | 182, 201, 202 | stat.w |
| ICOMSymbols | `x` | U+0078 | 9 | 210, 211, 212, 214 | stat.x |
| ICOMSymbols | `¡` | U+00A1 | 3 | 266 | 1.380649E-23 _J/_¡K |
| ICOMSymbols | `“` | U+201C | 6 | 164, 180, 221, 228, 234 | Macintosh®: Press “+Enter. |
| SegoeUISymbol | `►` | U+25BA | 58 | 279, 280, 281, 282, 283 | ► |
| TI84KeySymbols | `Ç` | U+00C7 | 12 | 182, 210, 211, 213 | Stat.Ç |
| TINspireKeysCX | `+` | U+002B | 2 | 215, 219 | + key |
| TINspireKeysCX | `-` | U+002D | 3 | 215, 216, 219 | - key |
| TINspireKeysCX | `/` | U+002F | 54 | 5, 6, 17, 56, 108 | /p keys |
| TINspireKeysCX | `0` | U+0030 | 4 | 240, 241 | 0B keys, 0H keys |
| TINspireKeysCX | `1` | U+0031 | 4 | 232, 233, 234 | 1 key |
| TINspireKeysCX | `=` | U+003D | 14 | 123, 124, 127, 128, 221 | /= keys |
| TINspireKeysCX | `@` | U+0040 | 1 | 192 | by pressing @ instead of ·. |
| TINspireKeysCX | `B` | U+0042 | 2 | 240, 241 | 0B keys, 0H keys |
| TINspireKeysCX | `E` | U+0045 | 1 | 63 | different from pressing the character E |
| TINspireKeysCX | `H` | U+0048 | 2 | 240, 241 | 0B keys, 0H keys |
| TINspireKeysCX | `^` | U+005E | 5 | 219, 220 | ^+ keys |
| TINspireKeysCX | `_` | U+005F | 5 | 195, 236, 237, 257 | to type _ , press /_. |
| TINspireKeysCX | `c` | U+0063 | 5 | 74, 155, 156, 204, 268 | Handheld: Hold down the c key |
| TINspireKeysCX | `d` | U+0064 | 1 | 268 | The d or c key was pressed during a long calculation or during program |
| TINspireKeysCX | `h` | U+0068 | 1 | 239 | /h key |
| TINspireKeysCX | `i` | U+0069 | 1 | 232 | i key |
| TINspireKeysCX | `k` | U+006B | 12 | 221, 226, 232, 234, 235 | /k keys |
| TINspireKeysCX | `l` | U+006C | 6 | 5, 6, 218, 220 | l key |
| TINspireKeysCX | `p` | U+0070 | 3 | 5, 217, 220 | /p keys |
| TINspireKeysCX | `q` | U+0071 | 4 | 5, 219, 228, 229 | /q keys |
| TINspireKeysCX | `r` | U+0072 | 3 | 216, 217, 220 | r key |
| TINspireKeysCX | `s` | U+0073 | 3 | 6, 111, 112 | /s key |
| TINspireKeysCX | `t` | U+0074 | 1 | 240 | /t keys |
| TINspireKeysCX | `u` | U+0075 | 6 | 6, 63, 69, 108, 109 | u keys |
| TINspireKeysCX | `v` | U+0076 | 3 | 17, 221, 262 | /v keys |
| TINspireKeysCX | `y` | U+0079 | 9 | 106, 121, 122, 123, 183 | stat.y |
| TINspireKeysCX | `¢` | U+00A2 | 1 | 5 | (¢). |
| TINspireKeysCX | `µ` | U+00B5 | 17 | 34, 35, 36, 37, 38 | µ key |
| TINspireKeysCX | `·` | U+00B7 | 20 | 17, 56, 74, 115, 144 | argument and pressing /·. |
| TINspireKeysCX | `º` | U+00BA | 3 | 54, 226, 235 | Use a prime symbol (press º) to denote |

### TI-Nspire_CXII-HH_Guidebook_EN.pdf

- Páginas: 107
- Imagens: 183 no total, 144 únicas por hash.
- Imagens mais repetidas (hash: vezes): `360847a6c2b5eef8`: 14, `b904ebae023f6996`: 6, `eb6d7fdca0bb3ce7`: 4, `81f3d393badae61c`: 3, `3ecebc57fe386cab`: 2
- Fontes (caracteres): Calibri (93991), Calibri-Bold (7687), Calibri-Italic (4617), Calibri-BoldItalic (2269), TINspireKeysCX (1441), CourierNewPS-BoldMT (1208), TimesNewRomanPS-ItalicMT (50), ICOMSymbols (45), MS-Gothic (22), TINspireKeys (6), TINspireKeysTouch (2)
- Amostra: p. 3: Contents Getting Started with TI-Nspire™CX II Handhelds 1 About Math Modes 1 TI-Nspire™CX II Handheld Keys 2 Preparing the TI-Nspire™CX II Handheld for Use 2 Turning On the TI-Nspire™CX II Handheld for the First Time 3 Adjusting the Brightness of the Backlighting 5 Using the TI-Nspire™Touchpad 5 Und

| Fonte | Caractere | Código | Ocorrências | Páginas de exemplo | Contexto |
|---|---|---|---|---|---|
| ICOMSymbols | `5` | U+0035 | 3 | 71, 78, 85 | Press the 5 and 6 keys to highlight the desired option, then press x or · to |
| ICOMSymbols | `6` | U+0036 | 8 | 10, 18, 52, 68, 71 | Press 6 to scroll through the languages, and then press x or · to select a |
| ICOMSymbols | `p` | U+0070 | 2 | 7, 17 | stacked fractions, p, e, radicals ‡, and other constants such as ln(5) and sin(2 |
| ICOMSymbols | `q` | U+0071 | 1 | 17 | (p, à, q, and so on) |
| ICOMSymbols | `¡` | U+00A1 | 5 | 17, 76, 106 | (? ! $ ¡ ' % " : ; _ \) |
| ICOMSymbols | `à` | U+00E0 | 1 | 17 | (p, à, q, and so on) |
| ICOMSymbols | `Ÿ` | U+0178 | 12 | 7, 8 | Ÿ |
| ICOMSymbols | `‡` | U+2021 | 1 | 7 | stacked fractions, p, e, radicals ‡, and other constants such as ln(5) and sin(2 |
| TINspireKeys | `;` | U+003B | 3 | 54, 55 | Use the ; key to enter specially accented or punctuated characters in applicatio |
| TINspireKeysCX | `(` | U+0028 | 1 | 17 | / ( |
| TINspireKeysCX | `)` | U+0029 | 1 | 17 | / ) |
| TINspireKeysCX | `+` | U+002B | 8 | 11, 19, 39 | Brighter: Press / and tap +. |
| TINspireKeysCX | `-` | U+002D | 7 | 11, 19, 39 | Dimmer: Press and hold / and tap -. |
| TINspireKeysCX | `.` | U+002E | 6 | 8, 16, 26, 50, 58 | . Deletes the previous |
| TINspireKeysCX | `/` | U+002F | 119 | 8, 9, 11, 15, 16 | / Provides access to the function or character |
| TINspireKeysCX | `1` | U+0031 | 29 | 15, 18, 23, 26, 27 | To go to the end of the Hints file, press / 1. |
| TINspireKeysCX | `2` | U+0032 | 32 | 20, 27, 28, 29, 30 | / 2 |
| TINspireKeysCX | `3` | U+0033 | 19 | 9, 15, 18, 27, 29 | default setting, press c 5 3 to access the Handheld Setup screen where you can |
| TINspireKeysCX | `4` | U+0034 | 17 | 20, 27, 28, 29, 30 | / 4 / / 6 |
| TINspireKeysCX | `5` | U+0035 | 28 | 9, 26, 29, 30, 35 | default setting, press c 5 3 to access the Handheld Setup screen where you can |
| TINspireKeysCX | `6` | U+0036 | 26 | 20, 30, 50, 56, 57 | / 4 / / 6 |
| TINspireKeysCX | `7` | U+0037 | 10 | 15, 18, 28, 30, 40 | To go back to the beginning of the file, press / 7. |
| TINspireKeysCX | `8` | U+0038 | 6 | 19, 30, 40, 49, 61 | / 8 |
| TINspireKeysCX | `9` | U+0039 | 3 | 15, 18, 72 | To page up, press / 9. |
| TINspireKeysCX | `;` | U+003B | 2 | 16, 19 | ; |
| TINspireKeysCX | `=` | U+003D | 2 | 17 | = |
| TINspireKeysCX | `@` | U+0040 | 2 | 19 | g @ |
| TINspireKeysCX | `A` | U+0041 | 3 | 13, 19, 31 | the Home screen, type A. |
| TINspireKeysCX | `B` | U+0042 | 3 | 13, 19, 32 | Home screen, type B. |
| TINspireKeysCX | `C` | U+0043 | 8 | 16, 26, 45, 46, 51 | / C |
| TINspireKeysCX | `E` | U+0045 | 1 | 20 | / E |
| TINspireKeysCX | `F` | U+0046 | 1 | 19 | / F |
| TINspireKeysCX | `G` | U+0047 | 1 | 19 | / G |
| TINspireKeysCX | `H` | U+0048 | 1 | 19 | / H |
| TINspireKeysCX | `I` | U+0049 | 2 | 17, 47 | / I |
| TINspireKeysCX | `K` | U+004B | 1 | 17 | / K |
| TINspireKeysCX | `L` | U+004C | 1 | 23 | Click inside the list, and then press L to jump to the entries that begin with “ |
| TINspireKeysCX | `M` | U+004D | 1 | 20 | / M |
| TINspireKeysCX | `N` | U+004E | 2 | 17, 34 | / N |
| TINspireKeysCX | `O` | U+004F | 1 | 17 | / O |
| TINspireKeysCX | `R` | U+0052 | 1 | 20 | / R |
| TINspireKeysCX | `S` | U+0053 | 3 | 17, 34, 47 | / S |
| TINspireKeysCX | `T` | U+0054 | 1 | 20 | / T |
| TINspireKeysCX | `V` | U+0056 | 8 | 16, 27, 45, 46, 47 | / V |
| TINspireKeysCX | `W` | U+0057 | 2 | 17, 51 | / W |
| TINspireKeysCX | `X` | U+0058 | 3 | 16, 26, 47 | / X |
| TINspireKeysCX | `Y` | U+0059 | 1 | 16 | / Y |
| TINspireKeysCX | `Z` | U+005A | 2 | 16, 51 | / Z |
| TINspireKeysCX | `^` | U+005E | 1 | 16 | / ^ |
| TINspireKeysCX | `_` | U+005F | 2 | 16, 55 | / _ |
| TINspireKeysCX | `b` | U+0062 | 75 | 8, 18, 21, 26, 27 | bDisplays the application or |
| TINspireKeysCX | `c` | U+0063 | 21 | 8, 9, 12, 19, 36 | c Turns on the handheld. If |
| TINspireKeysCX | `d` | U+0064 | 13 | 8, 16, 21, 30, 31 | d Removes menus or dialog boxes from the |
| TINspireKeysCX | `e` | U+0065 | 27 | 8, 10, 12, 18, 24 | e Moves to the next entry field. |
| TINspireKeysCX | `g` | U+0067 | 15 | 8, 15, 16, 18, 19 | g Makes the next character typed upper-case. |
| TINspireKeysCX | `h` | U+0068 | 2 | 8, 16 | h Displays stored variables. |
| TINspireKeysCX | `k` | U+006B | 5 | 16, 22, 23, 52, 53 | / k |
| TINspireKeysCX | `l` | U+006C | 1 | 21 | Type 2 l 8 to begin the expression. |
| TINspireKeysCX | `p` | U+0070 | 3 | 16, 19, 21 | g p |
| TINspireKeysCX | `q` | U+0071 | 1 | 17 | / q |
| TINspireKeysCX | `r` | U+0072 | 1 | 21 | r 43 p 12 |
| TINspireKeysCX | `s` | U+0073 | 1 | 17 | / s |
| TINspireKeysCX | `t` | U+0074 | 4 | 16, 19, 23, 54 | t |
| TINspireKeysCX | `u` | U+0075 | 1 | 17 | / u |
| TINspireKeysCX | `v` | U+0076 | 2 | 17, 21 | / v |
| TINspireKeysCX | `x` | U+0078 | 39 | 10, 11, 12, 13, 33 | Press 6 to scroll through the languages, and then press x or · to select a |
| TINspireKeysCX | `~` | U+007E | 27 | 8, 17, 31, 32, 33 | ~ Opens the Document menu. |
| TINspireKeysCX | `¡` | U+00A1 | 20 | 14, 18, 26, 28, 29 | ¡ ¢ |
| TINspireKeysCX | `¢` | U+00A2 | 30 | 8, 10, 14, 18, 21 | Note: A ¢ symbol on a key indicates access to multiple options. To access an opt |
| TINspireKeysCX | `£` | U+00A3 | 39 | 18, 22, 25, 26, 28 | / £ |
| TINspireKeysCX | `¤` | U+00A4 | 33 | 18, 22, 24, 25, 26 | / ¤ |
| TINspireKeysCX | `µ` | U+00B5 | 3 | 15, 16, 17 | Press / µ. |
| TINspireKeysCX | `·` | U+00B7 | 63 | 8, 10, 11, 12, 13 | · Evaluates an expression, |
| TINspireKeysCX | `¹` | U+00B9 | 1 | 17 | ¹ |
| TINspireKeysCX | `º` | U+00BA | 2 | 8, 17 | press º repeatedly or use the arrow keys on the Touchpad. Press · or click to |
| TINspireKeysCX | `»` | U+00BB | 7 | 8, 13, 17, 20, 21 | » Opens the Scratchpad for performing quick |
| TINspireKeysCX | `À` | U+00C0 | 2 | 35, 49 | À |
| TINspireKeysCX | `Á` | U+00C1 | 2 | 35, 49 | Á |
| TINspireKeysCX | `Â` | U+00C2 | 1 | 49 | Â Collapsed folder |
| TINspireKeysCX | `Ã` | U+00C3 | 1 | 49 | Ã System status indicators |
| TINspireKeysCX | `Ä` | U+00C4 | 1 | 49 | Ä File size |
| TINspireKeysCX | `Ê` | U+00CA | 1 | 15 | Shows status of the g, /, and Ê keys. |
| TINspireKeysCX | `é` | U+00E9 | 1 | 40 | Swap App cursor é is displayed on the screen. |
| TINspireKeysCX | `÷` | U+00F7 | 1 | 44 | Either press and hold x or press / x until the grab cursor ÷ is displayed. |
| TINspireKeysTouch | `b` | U+0062 | 1 | 93 | On a TI-Nspire™handheld, press b. |

### TI-Nspire_CX_SS_Guidebook_EN.pdf

- Páginas: 481
- Imagens: 944 no total, 722 únicas por hash.
- Imagens mais repetidas (hash: vezes): `ce11c607864d1625`: 9, `4881769e4a2ea44f`: 8, `0c8018afa9a18b8f`: 8, `1908a876a1f19e04`: 8, `f3c6490ed4802f1c`: 8
- Fontes (caracteres): Calibri (430531), Calibri-Bold (50100), Calibri-Italic (14369), Calibri-BoldItalic (8901), TimesNewRomanPS-ItalicMT (1560), CourierNewPS-BoldMT (1354), CourierNewPSMT (712), TINspireKeysCX (662), ICOMSymbols (388), TimesNewRomanPSMT (276), SegoeUISymbol (156), TINspireKeys (34), ICOM2Symbols (32), Symbol (2), ATHENA01 (2)
- Amostra: p. 3: Contents Getting Started with TI-Nspire™CX Student Software 1 Signing In with Your TI Account 2 Selecting the Handheld Type 3 Exploring the Documents Workspace 4 Changing Language 6 Using Software Menu Shortcuts 7 Using Handheld Keyboard Shortcuts 10 Using the Documents Workspace 16 Exploring the Do

| Fonte | Caractere | Código | Ocorrências | Páginas de exemplo | Contexto |
|---|---|---|---|---|---|
| ATHENA01 | `Ç` | U+00C7 | 1 | 304 | H0: p1=p2 (using the pooled sample proportion Ç) against one of the alternatives |
| ICOM2Symbols | `E` | U+0045 | 1 | 113 | 2.54   1.25E6   2p      xmin/10       2+3i (xN2) |
| ICOM2Symbols | `F` | U+0046 | 20 | 296, 298, 299, 304, 305 | χ² Pdf, and F Pdf), the option is available only if you type the distribution fu |
| ICOMSymbols | `&` | U+0026 | 4 | 114, 124, 370 | alternatives to using & (store), you can use “:=” or the Define command. All of  |
| ICOMSymbols | `-` | U+002D | 1 | 302 | in two populations (p1-p2). It takes as input the count of successes in each sam |
| ICOMSymbols | `6` | U+0036 | 2 | 18, 22 | Ctrl+6 |
| ICOMSymbols | `7` | U+0037 | 3 | 183, 235, 253 | At each attribute icon, press 7 or 8 to move through the options. For example, |
| ICOMSymbols | `8` | U+0038 | 3 | 183, 235, 253 | At each attribute icon, press 7 or 8 to move through the options. For example, |
| ICOMSymbols | `9` | U+0039 | 4 | 117, 183, 235, 253 | Use 9 and : to scroll the list. |
| ICOMSymbols | `:` | U+003A | 4 | 117, 183, 235, 253 | Use 9 and : to scroll the list. |
| ICOMSymbols | `G` | U+0047 | 10 | 292, 293 | Sum of the data, Gx |
| ICOMSymbols | `N` | U+004E | 12 | 113, 292, 293, 301, 305 | 2.54   1.25E6   2p      xmin/10       2+3i (xN2) |
| ICOMSymbols | `a` | U+0061 | 1 | 305 | the correlation coefficient r for the equation y=a+bx. It tests the null hypothe |
| ICOMSymbols | `b` | U+0062 | 6 | 305 | Computes a linear regression on the given data and a t test on the value of slop |
| ICOMSymbols | `c` | U+0063 | 14 | 298, 304 | c2 Pdf (c2 Pdf()) |
| ICOMSymbols | `f` | U+0066 | 1 | 210 | eye f¡ (default=160) |
| ICOMSymbols | `m` | U+006D | 57 | 289, 301, 302, 303, 306 | m0 |
| ICOMSymbols | `p` | U+0070 | 7 | 21, 113, 120, 159, 453 | (p, à, q, and so on) |
| ICOMSymbols | `q` | U+0071 | 2 | 21, 210 | (p, à, q, and so on) |
| ICOMSymbols | `r` | U+0072 | 5 | 305 | the correlation coefficient r for the equation y=a+bx. It tests the null hypothe |
| ICOMSymbols | `s` | U+0073 | 38 | 289, 292, 293, 297, 301 | s |
| ICOMSymbols | `v` | U+0076 | 3 | 289, 290 | v, Sx, n |
| ICOMSymbols | `x` | U+0078 | 5 | 292, 293, 300 | Sample mean, x |
| ICOMSymbols | `y` | U+0079 | 2 | 293 | Sample mean, x or y |
| ICOMSymbols | `{` | U+007B | 4 | 299, 300 | integer or a list of integers. 0{p{1 must be true. numtrials must be an integer  |
| ICOMSymbols | `\|` | U+007C | 8 | 151, 289, 290 | a floating-point value \|1×10-14. To restore the default, select the down- |
| ICOMSymbols | `¡` | U+00A1 | 8 | 21, 210, 464, 466 | (? ! $ ¡ ' % " : ; _ \) |
| ICOMSymbols | `à` | U+00E0 | 1 | 21 | (p, à, q, and so on) |
| ICOMSymbols | `ƒ` | U+0192 | 14 | 295, 302, 303, 304, 305 | Logistic Regression (dƒ0) (LogisticD) |
| ICOMSymbols | `ˆ` | U+02C6 | 2 | 349 | The pointer becomes a dotted vertical line and the boundary +/- ˆ displays when |
| ICOMSymbols | `“` | U+201C | 31 | 16, 58, 66, 78, 92 | Note: Mac® users should substitute “ (Cmd) anywhere Ctrl is used. |
| ICOMSymbols | `‡` | U+2021 | 2 | 453 | radicals ‡. |
| SegoeUISymbol | `▶` | U+25B6 | 156 | 12, 34, 48, 49, 50 | ▶Go to Help > License Info. |
| Symbol | `Π` | U+03A0 | 1 | 120 | can be U.S. or Greek letters (but not Π or p), accented letters, and internation |
| TINspireKeys | `¢` | U+00A2 | 5 | 26, 36, 67, 68, 72 | Tools available for the Calculator application. Click ¢ to open the submenu |
| TINspireKeys | `£` | U+00A3 | 1 | 49 | ▶When the formatting toolbar is visible, click £ (located under the toolbar) to  |
| TINspireKeys | `¤` | U+00A4 | 11 | 31, 32, 34, 48, 49 | located. Click ¤ to navigate to another folder on the computer. |
| TINspireKeysCX | `(` | U+0028 | 1 | 20 | / ( |
| TINspireKeysCX | `)` | U+0029 | 1 | 21 | / ) |
| TINspireKeysCX | `+` | U+002B | 2 | 23 | g + |
| TINspireKeysCX | `-` | U+002D | 2 | 23 | g - |
| TINspireKeysCX | `.` | U+002E | 1 | 20 | / . |
| TINspireKeysCX | `/` | U+002F | 92 | 19, 20, 21, 22, 23 | / µ |
| TINspireKeysCX | `1` | U+0031 | 2 | 22, 265 | / 1 |
| TINspireKeysCX | `2` | U+0032 | 1 | 23 | / 2 |
| TINspireKeysCX | `3` | U+0033 | 3 | 22, 100, 265 | / 3 |
| TINspireKeysCX | `4` | U+0034 | 1 | 24 | / 4 / / 6 |
| TINspireKeysCX | `6` | U+0036 | 1 | 24 | / 4 / / 6 |
| TINspireKeysCX | `7` | U+0037 | 2 | 21, 265 | / 7 |
| TINspireKeysCX | `8` | U+0038 | 1 | 23 | / 8 |
| TINspireKeysCX | `9` | U+0039 | 2 | 22, 265 | / 9 |
| TINspireKeysCX | `;` | U+003B | 2 | 20, 23 | ; |
| TINspireKeysCX | `=` | U+003D | 2 | 21 | = |
| TINspireKeysCX | `@` | U+0040 | 5 | 22, 23, 95, 104, 105 | g @ |
| TINspireKeysCX | `A` | U+0041 | 1 | 23 | / A |
| TINspireKeysCX | `B` | U+0042 | 1 | 23 | / B |
| TINspireKeysCX | `C` | U+0043 | 4 | 20, 110, 267, 271 | / C |
| TINspireKeysCX | `E` | U+0045 | 1 | 24 | / E |
| TINspireKeysCX | `F` | U+0046 | 1 | 23 | / F |
| TINspireKeysCX | `G` | U+0047 | 1 | 23 | / G |
| TINspireKeysCX | `H` | U+0048 | 1 | 23 | / H |
| TINspireKeysCX | `I` | U+0049 | 1 | 21 | / I |
| TINspireKeysCX | `K` | U+004B | 1 | 21 | / K |
| TINspireKeysCX | `M` | U+004D | 1 | 24 | / M |
| TINspireKeysCX | `N` | U+004E | 1 | 21 | / N |
| TINspireKeysCX | `O` | U+004F | 1 | 21 | / O |
| TINspireKeysCX | `R` | U+0052 | 2 | 24, 275 | / R |
| TINspireKeysCX | `S` | U+0053 | 2 | 21, 444 | / S |
| TINspireKeysCX | `T` | U+0054 | 2 | 24, 307 | / T |
| TINspireKeysCX | `V` | U+0056 | 5 | 20, 110, 268, 271, 283 | / V |
| TINspireKeysCX | `W` | U+0057 | 1 | 21 | / W |
| TINspireKeysCX | `X` | U+0058 | 1 | 20 | / X |
| TINspireKeysCX | `Y` | U+0059 | 1 | 20 | / Y |
| TINspireKeysCX | `Z` | U+005A | 1 | 20 | / Z |
| TINspireKeysCX | `^` | U+005E | 2 | 20, 284 | / ^ |
| TINspireKeysCX | `_` | U+005F | 2 | 20, 98 | / _ |
| TINspireKeysCX | `a` | U+0061 | 1 | 314 | Handheld: Press / a to grab, and then swipe or use the arrow keys to drag. |
| TINspireKeysCX | `b` | U+0062 | 21 | 22, 86, 89, 128, 216 | b |
| TINspireKeysCX | `c` | U+0063 | 11 | 23, 87, 90, 126, 214 | / c |
| TINspireKeysCX | `d` | U+0064 | 2 | 20 | / d |
| TINspireKeysCX | `e` | U+0065 | 4 | 22, 358 | e |
| TINspireKeysCX | `g` | U+0067 | 12 | 20, 22, 23, 263, 358 | g d |
| TINspireKeysCX | `h` | U+0068 | 14 | 20, 113, 115, 116, 117 | / h |
| TINspireKeysCX | `k` | U+006B | 5 | 20, 92, 95, 98, 100 | / k |
| TINspireKeysCX | `p` | U+0070 | 7 | 20, 23, 91, 124, 125 | g p |
| TINspireKeysCX | `q` | U+0071 | 3 | 21, 119 | / q |
| TINspireKeysCX | `r` | U+0072 | 8 | 91, 119, 124, 125, 262 | Handheld: Type r 43 p 12. |
| TINspireKeysCX | `s` | U+0073 | 1 | 21 | / s |
| TINspireKeysCX | `t` | U+0074 | 6 | 20, 23, 94, 97 | t |
| TINspireKeysCX | `u` | U+0075 | 1 | 21 | / u |
| TINspireKeysCX | `v` | U+0076 | 3 | 21, 91, 125 | / v |
| TINspireKeysCX | `x` | U+0078 | 1 | 163 | Handheld: Move the pointer to the shaded area and press / x. |
| TINspireKeysCX | `~` | U+007E | 13 | 21, 89, 90, 92, 126 | ~ |
| TINspireKeysCX | `¡` | U+00A1 | 3 | 17, 22, 445 | Ctrl+¡ |
| TINspireKeysCX | `¢` | U+00A2 | 4 | 17, 22, 113, 445 | Ctrl+¢ |
| TINspireKeysCX | `£` | U+00A3 | 5 | 17, 22, 445 | Ctrl+£ |
| TINspireKeysCX | `¤` | U+00A4 | 10 | 15, 17, 22, 29, 78 | Click ¤ to open the Choose language drop-down list. |
| TINspireKeysCX | `µ` | U+00B5 | 3 | 19, 21, 463 | / µ |
| TINspireKeysCX | `·` | U+00B7 | 26 | 20, 92, 101, 102, 104 | / · |
| TINspireKeysCX | `¹` | U+00B9 | 1 | 21 | ¹ |
| TINspireKeysCX | `º` | U+00BA | 1 | 21 | º |
| TINspireKeysCX | `»` | U+00BB | 2 | 21, 24 | / » |
| TINspireKeysCX | `À` | U+00C0 | 20 | 14, 15, 25, 26, 27 | À |
| TINspireKeysCX | `Á` | U+00C1 | 20 | 14, 15, 25, 26, 27 | Á |
| TINspireKeysCX | `Â` | U+00C2 | 18 | 14, 15, 25, 26, 27 | Â |
| TINspireKeysCX | `Ã` | U+00C3 | 9 | 14, 15, 25, 31, 33 | Ã |
| TINspireKeysCX | `Ä` | U+00C4 | 6 | 14, 15, 31, 53, 265 | Ä |
| TINspireKeysCX | `Å` | U+00C5 | 4 | 15, 32, 53, 265 | Å |
| TINspireKeysCX | `Æ` | U+00C6 | 2 | 32, 53 | Æ |
| TINspireKeysCX | `Ö` | U+00D6 | 1 | 463 | When a students presses Ö on the software, only calculations in log10 format are |
| TINspireKeysCX | `é` | U+00E9 | 1 | 339 | The pointer changes to é. |
| TINspireKeysCX | `ó` | U+00F3 | 1 | 338 | changes to ó on the vertical axis or ô on the horizontal axis. |
| TINspireKeysCX | `ô` | U+00F4 | 2 | 338 | changes to indicate whether Translation (ö) or Dilation (ô) is available in zone |
| TINspireKeysCX | `ö` | U+00F6 | 3 | 338, 340 | changes to indicate whether Translation (ö) or Dilation (ô) is available in zone |
| TINspireKeysCX | `÷` | U+00F7 | 3 | 334, 335, 339 | The pointer changes to an open hand ÷. |
| TINspireKeysCX | `ù` | U+00F9 | 1 | 338 | Click to grab. The pointer changes to a grasping hand ù. Drag to the desired |

### TI-Nspire_Lua_Scripting_API_Reference_Guide.pdf

- Páginas: 144
- Imagens: 37 no total, 37 únicas por hash.
- Fontes (caracteres): Calibri (155403), Calibri-Bold (38775), Consolas (18429), Calibri-Italic (4237), Verdana-Bold (221), Verdana (143), TimesNewRomanPS-ItalicMT (10), Calibri-BoldItalic (5), CambriaMath (3)
- Amostra: p. 3: Contents Chapter 1 Standard Libraries 1 1.1 Basic Library Functions 1 1.1.1 Coroutine Sub-Library 1 1.2 Module Library 1 1.3 String Library 1 1.4 Table Library 2 1.5 Math Library 2 1.6 Unimplemented Libraries and Functions 2 Chapter 2 Touch Library 3 2.1 Overview 3 2.1.1 On-Screen Keyboard and Scree

### TI-Nspire_Program_Editor_Guidebook_EN.pdf

- Páginas: 32
- Imagens: 59 no total, 59 únicas por hash.
- Fontes (caracteres): Calibri (28712), Calibri-Bold (3169), Calibri-Italic (1230), Calibri-BoldItalic (831), TimesNewRomanPS-ItalicMT (205), TimesNewRomanPSMT (88), TINspireKeysCX (76), ICOMSymbols (8), MS-Gothic (5)
- Amostra: p. 3: Contents Getting Started with the Program Editor 1 Defining a Program or Function 2 Viewing a Program or Function 5 Opening a Function or Program for Editing 6 Importing a Program from a Library 6 Creating a Copy of a Function or Program 6 Renaming a Program or Function 7 Changing the Library Access

| Fonte | Caractere | Código | Ocorrências | Páginas de exemplo | Contexto |
|---|---|---|---|---|---|
| ICOMSymbols | `{` | U+007B | 4 | 24, 25, 26 | x if x{5 |
| ICOMSymbols | `¦` | U+00A6 | 2 | 21 | You can use a function (but not a program) within an expression. For example: 3  |
| TINspireKeysCX | `/` | U+002F | 1 | 12 | Handheld: Press b 2 3, or press / R. |
| TINspireKeysCX | `2` | U+0032 | 1 | 12 | Handheld: Press b 2 3, or press / R. |
| TINspireKeysCX | `3` | U+0033 | 1 | 12 | Handheld: Press b 2 3, or press / R. |
| TINspireKeysCX | `R` | U+0052 | 1 | 12 | Handheld: Press b 2 3, or press / R. |
| TINspireKeysCX | `b` | U+0062 | 1 | 12 | Handheld: Press b 2 3, or press / R. |
| TINspireKeysCX | `c` | U+0063 | 2 | 14, 30 | Handheld: Hold down the c key and press · repeatedly. |
| TINspireKeysCX | `e` | U+0065 | 1 | 8 | Handheld: Press e to highlight Edit, and then press ·. |
| TINspireKeysCX | `g` | U+0067 | 1 | 12 | character on the handheld, press g p. |
| TINspireKeysCX | `p` | U+0070 | 1 | 12 | character on the handheld, press g p. |
| TINspireKeysCX | `}` | U+007D | 1 | 13 | While a program or function is running, the busy pointer } is displayed. |
| TINspireKeysCX | `~` | U+007E | 2 | 4, 5 | Handheld: Press ~ and select Insert > Program Editor > New. |
| TINspireKeysCX | `·` | U+00B7 | 7 | 8, 12, 13, 14, 30 | Handheld: Press e to highlight Edit, and then press ·. |
| TINspireKeysCX | `À` | U+00C0 | 16 | 4, 7, 20, 21, 22 | À Program Editor menu – This menu is available anytime you are in the Program Ed |
| TINspireKeysCX | `Á` | U+00C1 | 11 | 5, 22, 24, 25, 26 | Á Program Editor work area |
| TINspireKeysCX | `Â` | U+00C2 | 6 | 5, 22, 25, 26, 28 | Â |
| TINspireKeysCX | `Ã` | U+00C3 | 3 | 26, 28 | Ã |

### TI-Nspire_Python_Programming_Guidebook_EN.pdf

- Páginas: 60
- Imagens: 41 no total, 41 únicas por hash.
- Fontes (caracteres): Calibri (47963), CourierNewPSMT (3798), Calibri-Bold (3124), Calibri-Italic (1384), Calibri-BoldItalic (414), TINspireKeysCX (81), MS-Gothic (1), ICOMSymbols (1)
- Amostra: p. 3: Contents Getting Started with Python Programming 1 Python Modules 1 Installing a Python program as a module 2 Python Workspaces 3 Python Editor 3 Python Shell 7 Python Menu Map 10 Actions Menu 11 Run Menu 12 Tools Menu 13 Edit Menu 14 Built-ins Menu 15 Math Menu 18 Random Menu 20 TI PlotLib Menu 21 

| Fonte | Caractere | Código | Ocorrências | Páginas de exemplo | Contexto |
|---|---|---|---|---|---|
| ICOMSymbols | `“` | U+201C | 1 | 13 | “ (Cmd) anywhere Ctrl is used. For a complete list of TI-Nspire™handheld and |
| TINspireKeysCX | `(` | U+0028 | 1 | 52 | ( |
| TINspireKeysCX | `)` | U+0029 | 1 | 52 | ) |
| TINspireKeysCX | `.` | U+002E | 1 | 51 | . |
| TINspireKeysCX | `/` | U+002F | 2 | 11, 12 | h or /+L and selecting from the list or press b and select Variables > Vars: Las |
| TINspireKeysCX | `;` | U+003B | 1 | 52 | ; |
| TINspireKeysCX | `=` | U+003D | 1 | 51 | = |
| TINspireKeysCX | `@` | U+0040 | 1 | 52 | @ |
| TINspireKeysCX | `L` | U+004C | 1 | 11 | h or /+L and selecting from the list or press b and select Variables > Vars: Las |
| TINspireKeysCX | `b` | U+0062 | 13 | 6, 8, 9, 10, 11 | To add a new Python Editor page in the current problem, press b and select Add |
| TINspireKeysCX | `c` | U+0063 | 1 | 12 | Handheld: Press the c key. |
| TINspireKeysCX | `e` | U+0065 | 2 | 8 | argument to the next by pressing e (forward) or g+e (backward). Tooltips or |
| TINspireKeysCX | `g` | U+0067 | 1 | 8 | argument to the next by pressing e (forward) or g+e (backward). Tooltips or |
| TINspireKeysCX | `h` | U+0068 | 5 | 6, 9, 11, 51 | h key lists global user variables |
| TINspireKeysCX | `i` | U+0069 | 1 | 52 | i |
| TINspireKeysCX | `l` | U+006C | 1 | 51 | l |
| TINspireKeysCX | `p` | U+0070 | 1 | 52 | p |
| TINspireKeysCX | `q` | U+0071 | 1 | 51 | q |
| TINspireKeysCX | `r` | U+0072 | 1 | 52 | r |
| TINspireKeysCX | `s` | U+0073 | 1 | 52 | s |
| TINspireKeysCX | `u` | U+0075 | 1 | 52 | u |
| TINspireKeysCX | `v` | U+0076 | 1 | 52 | v |
| TINspireKeysCX | `}` | U+007D | 1 | 12 | While a program or function is running, the busy pointer } is displayed. |
| TINspireKeysCX | `~` | U+007E | 1 | 8 | To open an existing Python program, press ~ and select Insert > Add Python > Ope |
| TINspireKeysCX | `µ` | U+00B5 | 1 | 51 | µ |
| TINspireKeysCX | `·` | U+00B7 | 1 | 12 | select Edit > Go to Line. Enter the line number and press ·. The cursor will dis |
| TINspireKeysCX | `¹` | U+00B9 | 1 | 52 | ¹ |
| TINspireKeysCX | `º` | U+00BA | 1 | 52 | º |
| TINspireKeysCX | `Ë` | U+00CB | 1 | 51 | Ë |
| TINspireKeysCX | `Ì` | U+00CC | 1 | 51 | Ì |
| TINspireKeysCX | `Í` | U+00CD | 1 | 51 | Í |
| TINspireKeysCX | `Î` | U+00CE | 1 | 51 | Î |
| TINspireKeysCX | `Ï` | U+00CF | 1 | 51 | Ï |
| TINspireKeysCX | `Ñ` | U+00D1 | 1 | 51 | Ñ |
| TINspireKeysCX | `Ò` | U+00D2 | 1 | 52 | Ò |
| TINspireKeysCX | `Ó` | U+00D3 | 1 | 52 | Ó |
| TINspireKeysCX | `Ô` | U+00D4 | 1 | 52 | Ô |
| TINspireKeysCX | `Õ` | U+00D5 | 1 | 52 | Õ |
| TINspireKeysCX | `Ö` | U+00D6 | 1 | 52 | Ö |
| TINspireKeysCX | `Ú` | U+00DA | 1 | 52 | Ú |
| TINspireKeysCX | `Û` | U+00DB | 1 | 52 | Û |
| TINspireKeysCX | `Þ` | U+00DE | 1 | 52 | Þ |

### TI-Nspire_Writing_Lua_Scripts_Guide.pdf

- Páginas: 10
- Imagens: 29 no total, 29 únicas por hash.
- Fontes (caracteres): Calibri (14416), Calibri-Bold (1661), Calibri-Italic (277), Consolas (230), TimesNewRomanPS-ItalicMT (11), SegoeUISymbol (10), CourierNewPS-BoldMT (5)
- Amostra: p. 3: Contents Writing Lua Scripts 1 Overview of the Script Editor 1 Exploring the Script Editor Interface 1 Using the Toolbar 2 Using the Tools Panel 2 Using the Status Bar 3 Inserting New Scripts 3 Zooming Text in the Script Editor 3 Editing Scripts 4 Changing View Options 4 Setting Minimum API Level 4 

| Fonte | Caractere | Código | Ocorrências | Páginas de exemplo | Contexto |
|---|---|---|---|---|---|
| SegoeUISymbol | `▶` | U+25B6 | 10 | 7, 9, 10 | ▶To clear the scripting data in the Tools panel and restore the editor defaults, |

## Fase 4: validação da skill

Data: 2026-11-23. As 13 perguntas de controle foram respondidas só com a skill `consultar-docs-ti`, sem ler este relatório, `docs/md/_qa/` nem os PDFs. Antes dos manuais, o grep em `.claude/rules/` e no `HANDOFF.md` achou comportamento confirmado só para a pergunta 12 (`.claude/rules/lua.md`, que concorda com o manual). Índices (`INDEX.md`, `TOPICOS.md`) não contam como trechos. Nas perguntas 6, 8 e 13 o índice não tinha o termo, e o trecho foi achado com `grep -ril` no diretório do manual, como manda o passo 3 da skill.

| # | Pergunta | Resposta | Citação | Trechos abertos | Nº | ≤ 3 |
|---|---|---|---|---|---|---|
| 1 | nSolve: três formas de sintaxe | `nSolve(Equation,Var[=Guess])`; `nSolve(Equation,Var [=Guess],lowBound)`; `nSolve(Equation,Var [=Guess],lowBound,upBound)`. Na p. 132 há uma quarta forma, com restrição: `nSolve(Equation,Var[=Guess]) \| lowBound≤Var≤upBound`. | (Reference Guide, verbete nSolve(), p. 131 — docs/md/reference-guide/entries/nsolve.md) | reference-guide/entries/nsolve.md | 1 | sim |
| 2 | Request com promptString e var | `Request promptString, var[, DispFlag [, statusVar]]`. DispFlag omitido ou 1 mostra pergunta e resposta no histórico; 0 não mostra. statusVar exige DispFlag e vale 1 se o usuário clicou OK ou Enter/Ctrl+Enter, 0 caso contrário. | (Reference Guide, verbete Request, p. 154–155 — docs/md/reference-guide/entries/request.md) | reference-guide/entries/request.md | 1 | sim |
| 3 | DelVar | `DelVar Var1[, Var2] [, Var3] ...` ou `DelVar Var.`: "Deletes the specified variable or variable group from memory." Variáveis travadas geram mensagem de erro e só as destravadas são apagadas. | (Reference Guide, verbete DelVar, p. 53 — docs/md/reference-guide/entries/delvar.md) | reference-guide/entries/delvar.md | 1 | sim |
| 4 | Erro 870 | "Reserved name or system variable" (nome reservado ou variável do sistema). | (Reference Guide, Error Codes and Messages, p. 271 — docs/md/reference-guide/error-codes-and-messages/error-codes-and-messages.md) | reference-guide/error-codes-and-messages/error-codes-and-messages.md | 1 | sim |
| 5 | format(), "F[n]" | Formato fixo: n é o número de dígitos depois da vírgula decimal. | (Reference Guide, verbete format(), p. 78 — docs/md/reference-guide/entries/format.md) | reference-guide/entries/format.md | 1 | sim |
| 6 | Cores do realce de sintaxe | Palavras-chave e comandos nativos em azul, operadores em vermelho, strings em verde, comentários em cinza, números em preto. | (Program Editor Guidebook, Getting Started with the Program Editor, p. 4 — docs/md/program-editor/getting-started-with-the-program-editor.md) | program-editor/getting-started-with-the-program-editor.md; program-editor/defining-a-program-or-function.md (grep com o mesmo termo, sem resultado útil; foi o trecho da pergunta 7) | 2 | sim |
| 7 | Caminho de "Find and Replace" | Menu Actions > Find and Replace; digitar o texto a achar e o de substituição; Replace (primeira ocorrência depois do cursor) ou Replace All. | (Program Editor Guidebook, Getting Started with the Program Editor > Finding and Replacing Text, p. 11 — docs/md/program-editor/defining-a-program-or-function.md) | program-editor/defining-a-program-or-function.md | 1 | sim |
| 8 | Refresh Libraries | Computador: menu Tools > Refresh Libraries. Calculadora: `[ctrl] [menu]` (ctrl e depois menu) e escolher Refresh Libraries. | (Student Software Guidebook, Libraries > Using Library Objects > Refreshing the Libraries, p. 439 — docs/md/student-software/using-library-objects.md) | student-software/using-library-objects.md | 1 | sim |
| 9 | Menu de contexto de um aplicativo | Pressionar `[ctrl] [menu]` (ctrl e depois menu); as opções dependem do objeto selecionado ou da posição do cursor. | (Handheld Guidebook, Working with Applications > Context Menus > Using the Context Menu, p. 42 — docs/md/handheld-guidebook/working-with-applications.md) | handheld-guidebook/working-with-applications.md | 1 | sim |
| 10 | Tamanho do nome de variável | Formas `xxx` ou `xxx.yyy`: a parte xxx tem de 1 a 16 caracteres; a parte yyy, se usada, de 1 a 15. | (Student Software Guidebook, Using Variables > Naming Variables, p. 119 — docs/md/student-software/naming-variables.md) | student-software/naming-variables.md | 1 | sim |
| 11 | Inserir script Lua; quando é salvo | Abrir o documento; Insert > Script Editor > Insert Script; digitar o título (máx. 32 caracteres) e OK; escrever o script; Set Script para executar; Focus Script para ver. Set Script só atualiza a aplicação: o script só é salvo ao salvar o documento (File > Save Document); fechar sem salvar perde o trabalho. | (Writing Lua Scripts Guide, Inserting New Scripts, p. 6 — docs/md/writing-lua-scripts/inserting-new-scripts.md); (Writing Lua Scripts Guide, Saving Script Applications, p. 8 — docs/md/writing-lua-scripts/setting-minimum-api-level.md) | writing-lua-scripts/inserting-new-scripts.md; writing-lua-scripts/setting-minimum-api-level.md | 2 | sim |
| 12 | math.eval na inicialização; Listing 12.1 | Não: "math.eval is not available during script initialization" (p. 52). O Listing 12.1 converte o número Lua em string e troca o "e" da notação científica pelo caractere Unicode U+F000 (`string.uchar(0xF000)`), para que math.eval aceite a expressão (p. 51). Confirmado também em `.claude/rules/lua.md`. | (Lua API Reference, 12.1 eval, p. 51–52 — docs/md/lua-api/12.1-eval.md) | lua-api/12.1-eval.md | 1 | sim |
| 13 | Respostas numéricas do Python × Calculator | Não necessariamente: "Some numeric answers may vary from the Calculator results due to differences in the underlying math implementations." | (Python Guidebook, Getting Started with Python Programming, p. 4 — docs/md/python/getting-started-with-python-programming.md) | python/getting-started-with-python-programming.md; python/python-shell.md (grep com o mesmo termo, sem a resposta) | 2 | sim |

**Resultado:** 13 de 13 perguntas respondidas com citação correta (manual, seção ou verbete, página e arquivo) e no máximo 3 trechos (dez com 1 trecho, três com 2).
