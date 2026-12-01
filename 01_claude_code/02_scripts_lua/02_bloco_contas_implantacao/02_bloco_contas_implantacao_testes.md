# Bateria de testes: Bloco 2, contas da implantação

Arquivos: `02_bloco_contas_implantacao.tib` (biblioteca `pcc3412`: `ci_arred`, `ci_dist`) e `02_bloco_contas_implantacao.lua` (script).

Casos: T1 a T4 da estrutura do bloco (`01_claude_code/00_estrutura_blocos/02_bloco_contas_implantacao.md`), mais o teste da validação 5 dentro do T3. Valores em R$ mil da moeda da base (pelo Ipca); saídas de caixa com sinal negativo.

Rode na ordem T1, T2, T3, T4. A ordem também testa duas hipóteses da etapa 2:

- T1 tem itens no modo 1: grava `ci_param_i = {}` (lista vazia);
- T1 → T2 muda N de 17 para 18, e T2 → T3 muda de 3 para 2 itens: a planilha recebe listas de outro tamanho e a coluna do item 3 volta a zero.

## Antes de começar

- Biblioteca `pcc3412.tns` em MyLib com `ci_arred` e `ci_dist`, e Refresh Libraries feito.
- Documento do bloco (`bloco_02.tns`) com o script e a planilha no problema 1, colunas ligadas pela célula de fórmula (Var > Link To):

| Coluna | Lista | Linhas |
|---|---|---|
| A | `ci_meses` | meses 1..N |
| B a G | `ci_col_1` a `ci_col_6` | meses 1..N |
| H | `ci_soma` | meses 1..N |
| I | `ci_nomes` | 1..6 = itens 1 a 6; 7 = contas da implantação |
| J | `ci_totais` | idem |
| K | `ci_perc` | idem |

Como digitar no script:

- Tab ou seta para baixo: próximo campo (no último campo, passa à tela seguinte). Shift+Tab ou seta para cima: campo anterior. Setas para os lados: troca de tela. Enter: calcula, de qualquer tela.
- Os campos guardam o que foi digitado no teste anterior. Ao entrar num campo, o primeiro caractere digitado substitui o conteúdo inteiro: digite o valor da tabela mesmo que o campo já pareça certo.
- Nome: `1`, `2` ou `3` vira o nome padrão ao sair do campo.
- Decimal com ponto; listas separadas por vírgula, sem espaços.
- Em todos os casos, as colunas E, F e G (`ci_col_4` a `ci_col_6`) ficam com 0 em todas as linhas.

---

## T1: Caso 6 (Resolução Completa, p. 98)

### Digitar

Tela Geral:

| Campo | Digitar |
|---|---|
| Periodos N | `17` |
| Itens | `3` |

Itens:

| Campo | Item 1 | Item 2 | Item 3 |
|---|---|---|---|
| Nome | `1` | `2` | `3` |
| Total | `10000` | `2160` | `18000` |
| Modo | `1` | `1` | `2` |
| Meses | `1` | `2,3,4,5` | `6,7,8,9,10,11,12,13,14,15,16,17` |
| Param. | (ignorado no modo 1) | (ignorado no modo 1) | `4/100,4/100,4/100,25/300,25/300,25/300,37/300,37/300,37/300,26/300,26/300,26/300` |
| Arred. | `1,1,1` | `1,1,1` | `1,1,1` |

Enter.

### Esperado no script

- Faixa verde "Calculado. Listas ci_* gravadas." e tela Resultado. Se a faixa vier vermelha com "Nao gravou: ci_param_1, ci_param_2", a lista vazia não é aceita pelo `var.store` (anote; as colunas da planilha já foram gravadas).
- Legenda:

| Item | TOTAL | % |
|---|---|---|
| 1 Terreno e despesas correlatas | -10000 | 33.16% |
| 2 Projetos, planejamento e estruturacao | -2160 | 7.16% |
| 3 Construcao do empreendimento | -18000 | 59.68% |
| Contas da implantacao | -30160 | 100.00% |

### Esperado na planilha (17 linhas)

| Linha | A `ci_meses` | B `ci_col_1` | C `ci_col_2` | D `ci_col_3` | H `ci_soma` |
|---|---|---|---|---|---|
| 1 | 1 | -10000 | 0 | 0 | -10000 |
| 2 | 2 | 0 | -540 | 0 | -540 |
| 3 | 3 | 0 | -540 | 0 | -540 |
| 4 | 4 | 0 | -540 | 0 | -540 |
| 5 | 5 | 0 | -540 | 0 | -540 |
| 6 | 6 | 0 | 0 | -720 | -720 |
| 7 | 7 | 0 | 0 | -720 | -720 |
| 8 | 8 | 0 | 0 | -720 | -720 |
| 9 | 9 | 0 | 0 | -1500 | -1500 |
| 10 | 10 | 0 | 0 | -1500 | -1500 |
| 11 | 11 | 0 | 0 | -1500 | -1500 |
| 12 | 12 | 0 | 0 | -2220 | -2220 |
| 13 | 13 | 0 | 0 | -2220 | -2220 |
| 14 | 14 | 0 | 0 | -2220 | -2220 |
| 15 | 15 | 0 | 0 | -1560 | -1560 |
| 16 | 16 | 0 | 0 | -1560 | -1560 |
| 17 | 17 | 0 | 0 | -1560 | -1560 |

| Linha | I `ci_nomes` | J `ci_totais` | K `ci_perc` |
|---|---|---|---|
| 1 | Terreno e despesas correlatas | -10000 | 33.1565 |
| 2 | Projetos, planejamento e estruturacao | -2160 | 7.16180 |
| 3 | Construcao do empreendimento | -18000 | 59.6817 |
| 4 | - | 0 | 0 |
| 5 | - | 0 | 0 |
| 6 | - | 0 | 0 |
| 7 | Contas da implantacao | -30160 | 100 |

O número de casas de `ci_perc` depende do formato de exibição do documento.

### Conferência na Calculator (mesmo problema)

| Digitar | Esperado |
|---|---|
| `ci_param_1` | `{}` (lista vazia) |
| `ci_param_3` | os 12 percentuais em decimal |
| `ci_arr_3` | `{1,1,1}` |

---

## T2: Caso 7 (Resolução Completa, p. 117)

### Digitar

Tela Geral:

| Campo | Digitar |
|---|---|
| Periodos N | `18` |
| Itens | `3` |

Itens:

| Campo | Item 1 | Item 2 | Item 3 |
|---|---|---|---|
| Nome | `1` | `2` | `3` |
| Total | `28000` | `8400` | `70000` |
| Modo | `1` | `1` | `2` |
| Meses | `1,2,3,4,5,6` | `2,3,4,5,6` | `7,8,9,10,11,12,13,14,15,16,17,18` |
| Param. | (ignorado no modo 1) | (ignorado no modo 1) | `4/100,4/100,4/100,25/300,25/300,25/300,37/300,37/300,37/300,26/300,26/300,26/300` |
| Arred. | `1,10,1` | `1,1,1` | `1,1,1` |

Enter.

### Esperado no script

- Faixa verde e tela Resultado.

| Item | TOTAL | % |
|---|---|---|
| 1 Terreno e despesas correlatas | -28000 | 26.32% |
| 2 Projetos, planejamento e estruturacao | -8400 | 7.89% |
| 3 Construcao do empreendimento | -70000 | 65.79% |
| Contas da implantacao | -106400 | 100.00% |

### Esperado na planilha (18 linhas: a planilha ganha a linha 18)

| Linha | A `ci_meses` | B `ci_col_1` | C `ci_col_2` | D `ci_col_3` | H `ci_soma` |
|---|---|---|---|---|---|
| 1 | 1 | -4670 | 0 | 0 | -4670 |
| 2 | 2 | -4670 | -1680 | 0 | -6350 |
| 3 | 3 | -4670 | -1680 | 0 | -6350 |
| 4 | 4 | -4670 | -1680 | 0 | -6350 |
| 5 | 5 | -4670 | -1680 | 0 | -6350 |
| 6 | 6 | -4650 | -1680 | 0 | -6330 |
| 7 | 7 | 0 | 0 | -2800 | -2800 |
| 8 | 8 | 0 | 0 | -2800 | -2800 |
| 9 | 9 | 0 | 0 | -2800 | -2800 |
| 10 | 10 | 0 | 0 | -5834 | -5834 |
| 11 | 11 | 0 | 0 | -5834 | -5834 |
| 12 | 12 | 0 | 0 | -5834 | -5834 |
| 13 | 13 | 0 | 0 | -8634 | -8634 |
| 14 | 14 | 0 | 0 | -8634 | -8634 |
| 15 | 15 | 0 | 0 | -8634 | -8634 |
| 16 | 16 | 0 | 0 | -6067 | -6067 |
| 17 | 17 | 0 | 0 | -6067 | -6067 |
| 18 | 18 | 0 | 0 | -6062 | -6062 |

| Linha | I `ci_nomes` | J `ci_totais` | K `ci_perc` |
|---|---|---|---|
| 1 | Terreno e despesas correlatas | -28000 | 26.3158 |
| 2 | Projetos, planejamento e estruturacao | -8400 | 7.89474 |
| 3 | Construcao do empreendimento | -70000 | 65.7895 |
| 4 | - | 0 | 0 |
| 5 | - | 0 | 0 |
| 6 | - | 0 | 0 |
| 7 | Contas da implantacao | -106400 | 100 |

Falha de atualização: se a planilha continuar com 17 linhas, anote se a linha 18 aparece depois de clicar numa célula da coluna.

---

## T3: Prova Substitutiva de 2021 (quadro 2)

### Digitar

Tela Geral:

| Campo | Digitar |
|---|---|
| Periodos N | `18` |
| Itens | `2` |

Itens:

| Campo | Item 1 | Item 2 |
|---|---|---|
| Nome | `terreno, projetos e outros` | `3` |
| Total | `13700` | `24000` |
| Modo | `3` | `2` |
| Meses | `1,2,3,4` | `5,6,7,8,9,10,11,12,13,14,15,16` |
| Param. | `10100,1200,1200,1200` | `0.04,0.04,0.04,0.08,0.08,0.08,0.12,0.12,0.12,0.0933,0.0933,0.0934` |
| Arred. | `1,1,1` (ignorado no modo 3) | `3,1,1` |

Enter.

### Esperado no script

- Faixa verde e tela Resultado, com 4 quadradinhos na barra (Geral, 2 itens, Resultado).

| Item | TOTAL | % |
|---|---|---|
| 1 terreno, projetos e outros | -13700 | 36.34% |
| 2 Construcao do empreendimento | -24000 | 63.66% |
| Contas da implantacao | -37700 | 100.00% |

Os percentuais do T3 e do T4 não estão na estrutura do bloco: saem da regra "percentual do item = TOTAL do item / TOTAL das contas da implantação".

### Esperado na planilha (18 linhas)

| Linha | A `ci_meses` | B `ci_col_1` | C `ci_col_2` | D `ci_col_3` | H `ci_soma` |
|---|---|---|---|---|---|
| 1 | 1 | -10100 | 0 | 0 | -10100 |
| 2 | 2 | -1200 | 0 | 0 | -1200 |
| 3 | 3 | -1200 | 0 | 0 | -1200 |
| 4 | 4 | -1200 | 0 | 0 | -1200 |
| 5 | 5 | 0 | -960 | 0 | -960 |
| 6 | 6 | 0 | -960 | 0 | -960 |
| 7 | 7 | 0 | -960 | 0 | -960 |
| 8 | 8 | 0 | -1920 | 0 | -1920 |
| 9 | 9 | 0 | -1920 | 0 | -1920 |
| 10 | 10 | 0 | -1920 | 0 | -1920 |
| 11 | 11 | 0 | -2880 | 0 | -2880 |
| 12 | 12 | 0 | -2880 | 0 | -2880 |
| 13 | 13 | 0 | -2880 | 0 | -2880 |
| 14 | 14 | 0 | -2239 | 0 | -2239 |
| 15 | 15 | 0 | -2239 | 0 | -2239 |
| 16 | 16 | 0 | -2242 | 0 | -2242 |
| 17 | 17 | 0 | 0 | 0 | 0 |
| 18 | 18 | 0 | 0 | 0 | 0 |

A coluna D (`ci_col_3`) volta a 0 em todas as linhas, porque o item 3 não é usado.

| Linha | I `ci_nomes` | J `ci_totais` | K `ci_perc` |
|---|---|---|---|
| 1 | terreno, projetos e outros | -13700 | 36.3395 |
| 2 | Construcao do empreendimento | -24000 | 63.6605 |
| 3 | - | 0 | 0 |
| 4 | - | 0 | 0 |
| 5 | - | 0 | 0 |
| 6 | - | 0 | 0 |
| 7 | Contas da implantacao | -37700 | 100 |

### Teste da validação 5 (valores por período não fecham)

| Passo | O que fazer | Esperado |
|---|---|---|
| 1 | tela Item 1, campo Param., digitar `10100,1200,1200,1100`; Enter | faixa vermelha "Item 1: total - soma dos valores = 100"; a tela fica em "Item 1 de 2" |
| 2 | ir à planilha | nada mudou: os valores do T3 continuam |
| 3 | voltar ao script, Item 1, Param. `10100,1200,1200,1200`; Enter | faixa verde de novo |

---

## T4: Prova 2 de 2021 (quadro 2)

### Digitar

Tela Geral:

| Campo | Digitar |
|---|---|
| Periodos N | `18` |
| Itens | `2` |

Itens:

| Campo | Item 1 | Item 2 |
|---|---|---|
| Nome | `terreno, projetos e outros` | `3` |
| Total | `12300` | `22000` |
| Modo | `3` | `2` |
| Meses | `1,2,3,4` | `5,6,7,8,9,10,11,12,13,14,15,16` |
| Param. | `9000,1100,1100,1100` | `0.04,0.04,0.04,0.08,0.08,0.08,0.12,0.12,0.12,0.0933,0.0933,0.0934` |
| Arred. | `1,1,1` (ignorado no modo 3) | `1,1,1` |

Enter.

### Esperado no script

| Item | TOTAL | % |
|---|---|---|
| 1 terreno, projetos e outros | -12300 | 35.86% |
| 2 Construcao do empreendimento | -22000 | 64.14% |
| Contas da implantacao | -34300 | 100.00% |

### Esperado na planilha (18 linhas)

| Linha | A `ci_meses` | B `ci_col_1` | C `ci_col_2` | D `ci_col_3` | H `ci_soma` |
|---|---|---|---|---|---|
| 1 | 1 | -9000 | 0 | 0 | -9000 |
| 2 | 2 | -1100 | 0 | 0 | -1100 |
| 3 | 3 | -1100 | 0 | 0 | -1100 |
| 4 | 4 | -1100 | 0 | 0 | -1100 |
| 5 | 5 | 0 | -880 | 0 | -880 |
| 6 | 6 | 0 | -880 | 0 | -880 |
| 7 | 7 | 0 | -880 | 0 | -880 |
| 8 | 8 | 0 | -1760 | 0 | -1760 |
| 9 | 9 | 0 | -1760 | 0 | -1760 |
| 10 | 10 | 0 | -1760 | 0 | -1760 |
| 11 | 11 | 0 | -2640 | 0 | -2640 |
| 12 | 12 | 0 | -2640 | 0 | -2640 |
| 13 | 13 | 0 | -2640 | 0 | -2640 |
| 14 | 14 | 0 | -2053 | 0 | -2053 |
| 15 | 15 | 0 | -2053 | 0 | -2053 |
| 16 | 16 | 0 | -2054 | 0 | -2054 |
| 17 | 17 | 0 | 0 | 0 | 0 |
| 18 | 18 | 0 | 0 | 0 | 0 |

| Linha | I `ci_nomes` | J `ci_totais` | K `ci_perc` |
|---|---|---|---|
| 1 | terreno, projetos e outros | -12300 | 35.8601 |
| 2 | Construcao do empreendimento | -22000 | 64.1399 |
| 3 | - | 0 | 0 |
| 4 | - | 0 | 0 |
| 5 | - | 0 | 0 |
| 6 | - | 0 | 0 |
| 7 | Contas da implantacao | -34300 | 100 |

---

## No aparelho

Os mesmos casos, depois de transferir `pcc3412.tns` para a pasta MyLib da calculadora e o documento do bloco para qualquer pasta, e de atualizar as bibliotecas (no manual: ctrl e depois menu, Student Software Guidebook, p. 439; no aparelho, ainda não usado).

Hipóteses que só o aparelho confirma:

- tab, as setas e enter chegam ao script (Lua API, 8.42, 8.3 e 8.20);
- a tecla de vírgula e a de ponto chegam pelo `on.charIn`;
- a tecla ÷ manda `/` ao script (necessária para `25/300` no T1 e no T2; no T3 e no T4 os percentuais estão em decimal);
- a tecla del apaga o último caractere (`on.backspaceKey`, Lua API, 8.8);
- o layout cabe na tela, sem corte.

---

## Resultados

| Caso | Student Software | Aparelho | Observação |
|---|---|---|---|
| T1 script | | | |
| T1 planilha | | | |
| T1 Calculator (`ci_param_1 = {}`) | | | |
| T2 script | | | |
| T2 planilha (linha 18 aparece) | | | |
| T3 script | | | |
| T3 planilha (coluna D zerada) | | | |
| T3 validação 5 | | | |
| T4 script | | | |
| T4 planilha | | | |
