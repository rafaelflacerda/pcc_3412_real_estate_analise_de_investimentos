# Bloco 1: Contas da implantação

Monta o quadro "fluxo do orçamento da implantação": uma coluna por item de custo, a coluna "contas da implantação" (soma dos itens), a linha TOTAL e a linha de percentuais.

Valores em R$ mil da moeda da base (pelo Ipca). Saídas de caixa com sinal negativo.

Fontes: Caso 6 (Resolução Completa, p. 96 e 98); Caso 7 (p. 117); Prova 2 de 2021 e Prova Substitutiva de 2021 (quadro 2).

## Divisão do trabalho

- Lua: tela de entrada, validações, mensagens e gravação das variáveis.
- TI-Basic (biblioteca `pcc3412`): contas de cada item.
- Lists & Spreadsheet: exibição do quadro final.

## Entradas

| # | Pergunta | Formato |
|---|---|---|
| 0 | Número de períodos N | inteiro ≥ 1 |
| 1 | Número de itens | inteiro de 1 a 6; padrão 3 |
| 2 | Nome de cada item | um dos nomes padrão ou nome livre |
| 3 | Total de cada item | número > 0, positivo (o sinal é aplicado no cálculo) |
| 4 | Meses de cada item | lista de meses, um a um, não precisam ser contínuos |
| 5 | Forma de distribuição de cada item | igual, percentual ou valores por período |
| 6 | Percentuais (se percentual) | um por mês informado; aceita frações (ex.: 25/300) |
| 7 | Valores (se valores por período) | um por mês informado |
| 8 | Arredondamento do item | usar o padrão ou definir método, múltiplo e ajuste |

Nomes padrão:
1. Terreno e despesas correlatas
2. Projetos, planejamento e estruturacao
3. Construcao do empreendimento

Os nomes ficam sem acento porque o fonte Lua é ASCII puro (`.claude/rules/lua.md`).

## Variáveis

Regras de nome: até 16 caracteres (objeto de biblioteca: até 15), começa com letra, letras ASCII, dígitos e `_` no meio do nome, sem acentos, sem nome do sistema (Student Software Guidebook, p. 119–120 e 438). `_` no início indica unidade e no fim indica número complexo: não usar nessas posições. Maiúsculas e minúsculas são o mesmo nome. Prefixo `ci_` (contas da implantação); conferido contra o índice do Reference Guide.

`i` = número do item, de 1 a 6.

### Entradas (gravadas pelo Lua)

| Variável | Tipo | Conteúdo |
|---|---|---|
| `ci_qtd_periodos` | número | N, número de períodos |
| `ci_qtd_itens` | número | número de itens |
| `ci_nome_i` | texto | nome do item i |
| `ci_total_i` | número | total do item i (positivo) |
| `ci_mes_i` | lista | meses do item i |
| `ci_modo_i` | número | distribuição: 1 = igual, 2 = percentual, 3 = valores por período |
| `ci_param_i` | lista | percentuais (modo 2) ou valores (modo 3); `{}` no modo 1 |
| `ci_arr_i` | lista | arredondamento do item i: {método, múltiplo, ajuste} |

### Saídas (gravadas pelo Lua com o resultado das contas)

| Variável | Tipo | Conteúdo |
|---|---|---|
| `ci_meses` | lista | {1, 2, ..., N} |
| `ci_col_i` | lista | coluna do item i, N elementos, valores negativos; itens não usados = lista de N zeros |
| `ci_soma` | lista | coluna "contas da implantação", N elementos |
| `ci_totais` | lista | {TOTAL do item 1, ..., TOTAL do item 6, TOTAL das contas da implantação} |
| `ci_perc` | lista | {% do item 1, ..., % do item 6, 100} |

### Funções da biblioteca `pcc3412`

| Função | Retorno |
|---|---|
| `ci_dist(tot,meses,modo,par,n,met,mult,aju)` | lista de N valores do item, já com sinal negativo |
| `ci_arred(v,met,mult)` | v arredondado pelo método e múltiplo |

Chamada pelo Lua (via `math.eval`): `pcc3412\ci_dist(...)`.

## Arredondamento

| Parâmetro | Opções | Padrão |
|---|---|---|
| método | exato, para cima, para baixo, mais próximo | para cima |
| múltiplo m | 1, 10, 100, ... | 1 |
| ajuste no último mês | sim, não | sim |

Cada item guarda o arredondamento na lista `ci_arr_i` = {método, múltiplo, ajuste}:

- método: 0 = exato, 1 = para cima, 2 = para baixo, 3 = mais próximo
- múltiplo: 1, 10, 100, ...
- ajuste: 1 = sim, 0 = não

Padrão: {1, 1, 1}. Exemplo: terreno do Caso 7 = {1, 10, 1}.

O Lua passa os três elementos da lista para `ci_dist` como `met`, `mult` e `aju`.

Aplicado ao valor positivo de cada mês, antes da troca de sinal:

- para cima: m · ceiling(v / m)
- para baixo: m · floor(v / m)
- mais próximo: m · round(v / m); metade arredonda para cima (Caso 4: 825,5 → 826)
- exato: sem arredondamento; o ajuste no último mês não se aplica

Ajuste no último mês: o maior mês da lista do item recebe total − soma dos demais meses já arredondados.

## Validações (no Lua)

Se alguma falhar, nada é calculado; a mensagem indica o item e o problema.

1. N e número de itens informados e dentro dos limites.
2. Todo item tem nome, total e pelo menos um mês.
3. Meses inteiros, entre 1 e N, sem repetição dentro do item.
4. Percentual: quantidade de percentuais = quantidade de meses; soma = 100% (tolerância 1e-9).
5. Valores por período: quantidade de valores = quantidade de meses; soma = total do item. Se não fechar, mostrar a diferença (total − soma).

## Cálculo

Para cada item i, com total T, k meses informados e cada mês j da lista (`ci_dist`):

1. Valor bruto do mês:
   - igual: v = T / k
   - percentual: v = T · p_j
   - valores por período: v = valor informado (sem arredondamento)
2. Arredondar v conforme o item (exceto valores por período).
3. Se houver ajuste: último mês = T − soma dos outros meses.
4. Coluna do item no mês j = −v. Meses fora da lista = 0.

Quadro:

- `ci_soma` = `ci_col_1 + ci_col_2 + ... + ci_col_6` (soma elemento a elemento)
- TOTAL de cada coluna = soma dos meses 1 a N
- percentual do item = TOTAL do item / TOTAL das contas da implantação

## Saída

| mês | item 1 | ... | item n | contas da implantação |
|---|---|---|---|---|
| TOTAL | −T1 | ... | −Tn | −soma |
| % | T1/soma | ... | Tn/soma | 100% |
| 1 ... N | valores | ... | valores | soma da linha |

## Casos de teste

### T1: Caso 6 (Resolução Completa, p. 98)

Entradas: N = 17; padrão de arredondamento em todos.

| Item | Total | Meses | Distribuição |
|---|---|---|---|
| Terreno e despesas correlatas | 10.000 | 1 | igual |
| Projetos, planejamento e estruturacao | 2.160 | 2, 3, 4, 5 | igual |
| Construcao do empreendimento | 18.000 | 6 a 17 | percentual: 4/100 ×3, 25/300 ×3, 37/300 ×3, 26/300 ×3 |

Esperado:

- terreno: mês 1 = −10.000
- projetos: meses 2 a 5 = −540
- construção: −720 (6 a 8), −1.500 (9 a 11), −2.220 (12 a 14), −1.560 (15 a 17)
- TOTAL: −10.000, −2.160, −18.000, −30.160
- %: 33,16%, 7,16%, 59,68%, 100,00%

### T2: Caso 7 (Resolução Completa, p. 117)

Entradas: N = 18.

| Item | Total | Meses | Distribuição | Arredondamento |
|---|---|---|---|---|
| Terreno e despesas correlatas | 28.000 | 1 a 6 | igual | {1, 10, 1}: para cima, m = 10, ajuste |
| Projetos, planejamento e estruturacao | 8.400 | 2 a 6 | igual | padrão {1, 1, 1} |
| Construcao do empreendimento | 70.000 | 7 a 18 | percentual: 4/100 ×3, 25/300 ×3, 37/300 ×3, 26/300 ×3 | padrão {1, 1, 1} |

Esperado:

- terreno: −4.670 (1 a 5), −4.650 (6)
- projetos: −1.680 (2 a 6)
- construção: −2.800 (7 a 9), −5.834 (10 a 12), −8.634 (13 a 15), −6.067 (16 e 17), −6.062 (18)
- contas da implantação: −4.670 (1), −6.350 (2 a 5), −6.330 (6)
- TOTAL: −28.000, −8.400, −70.000, −106.400
- %: 26,32%, 7,89%, 65,79%, 100,00%

### T3: Prova Substitutiva de 2021 (quadro 2)

Entradas: N = 18; 2 itens.

| Item | Total | Meses | Distribuição | Arredondamento |
|---|---|---|---|---|
| terreno, projetos e outros (nome livre) | 13.700 | 1, 2, 3, 4 | valores: 10.100, 1.200, 1.200, 1.200 | — |
| Construcao do empreendimento | 24.000 | 5 a 16 | percentual: 0,04 ×3, 0,08 ×3, 0,12 ×3, 0,0933, 0,0933, 0,0934 | {3, 1, 1}: mais próximo, m = 1, ajuste |

Esperado:

- construção: −960 (5 a 7), −1.920 (8 a 10), −2.880 (11 a 13), −2.239 (14 e 15), −2.242 (16)
- TOTAL: −13.700, −24.000, −37.700

Teste da validação 5: trocar o valor do mês 4 do primeiro item por 1.100. Esperado: erro com diferença de 100.

### T4: Prova 2 de 2021 (quadro 2)

Entradas: N = 18; 2 itens.

| Item | Total | Meses | Distribuição |
|---|---|---|---|
| terreno, projetos e outros (nome livre) | 12.300 | 1, 2, 3, 4 | valores: 9.000, 1.100, 1.100, 1.100 |
| Construcao do empreendimento | 22.000 | 5 a 16 | percentual: 0,04 ×3, 0,08 ×3, 0,12 ×3, 0,0933, 0,0933, 0,0934 |

Esperado (padrão de arredondamento):

- construção: −880 (5 a 7), −1.760 (8 a 10), −2.640 (11 a 13), −2.053 (14 e 15), −2.054 (16)
- TOTAL: −12.300, −22.000, −34.300

## Pendências a testar no Student Software e no aparelho

1. Atualização automática da planilha quando o Lua regrava as listas.
2. Lua e planilha no mesmo problema enxergam as mesmas variáveis.
3. Exibir na planilha o nome de cada item (`ci_nome_i`) no cabeçalho da coluna.
4. Uso de `_` no meio dos nomes, inclusive mais de um `_` no mesmo nome (`ci_total_1`). O manual permite `_` entre os caracteres, mas não trata de vários `_` no mesmo nome; e `.claude/rules/tibasic.md` (projeto anterior) proíbe, sem registrar o erro que motivou a regra. Testar antes de desenvolver:

| # | Onde | O que fazer | Resultado esperado |
|---|---|---|---|
| a | Calculator | `ci_total_1:=5`, depois `ci_total_1+1` | 6, sem erro e sem unidade |
| b | Lists & Spreadsheet | ligar uma coluna à lista `ci_col_1:={1,2,3}` | coluna mostra 1, 2, 3 |
| c | Biblioteca | `Define LibPub ci_dist(x)=x*2` em `pcc3412`, salvar em MyLib, Refresh Libraries, chamar `pcc3412\ci_dist(3)` | 6 |
| d | Lua | `var.store("ci_total_2", 7)`, depois `var.recall("ci_total_2")` | 7 |

Se algum falhar, remover o `_` de todos os nomes (ex.: `ci_total_1` → `citotal1`).