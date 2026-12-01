# Bloco 4: Receita de vendas (comercialização)

Monta o quadro "fluxo do orçamento da receita líquida de vendas": receitas por lote e parcela, contas conexas (preparo da comercialização, pp&m, corretagem), fluxo das vendas, impostos e receita de vendas depois de impostos, com linhas TOTAL e de percentuais.

Valores em R$ mil da moeda da base (pelo Ipca). Receitas com sinal positivo; contas com sinal negativo. Mesma linha do tempo do Bloco 2 (N = `ci_qtd_periodos`).

Fontes: Caso 6 (Lista Completa, p. 29; Resolução Completa, p. 100–103); Caso 4 (Lista Completa, p. 15; Resolução Completa, p. 56); Prova 2 de 2021 e Prova Substitutiva de 2021 (seção 4, quadro 3).

## Divisão do trabalho

- Lua: tela de entrada, validações, mensagens e gravação das variáveis.
- TI-Basic (biblioteca `pcc3412`): distribuição das parcelas, da ROL e das contas conexas (reusa `ci_dist`) e impostos (`cv_imp`).
- Lists & Spreadsheet: exibição do quadro final.

## Modos de entrada

| Modo | Uso | O que se informa |
|---|---|---|
| 1. Detalhado | Caso 6; Prova 2 e Sub de 2021 | lotes, parcelas de recebimento e contas conexas |
| 2. ROL informada | Caso 4 | ROL (receita operacional líquida), já líquida de impostos, pp&m e corretagem |

No modo 2, a ROL pode ser informada de duas formas:

| Forma | O que se informa | Exemplo |
|---|---|---|
| 2a. Mês a mês | lista de N valores | Caso 4: 294, 497, ..., 22.854 |
| 2b. Total e parcelas | total da ROL e até 3 parcelas, cada uma com % do total, meses, distribuição e arredondamento | Caso 4: total 29.300; 22% nos meses 1 a 17 (valores por período); 78% no mês 20 (Lista Completa, p. 15) |

Na forma 2b, cada parcela é calculada como as parcelas de um lote, sem preço, desconto, pp&m, corretagem nem impostos. No modo 2, a coluna "receita de vendas depois de impostos" é a própria ROL.

## Distribuição de um item pelos meses

Parcelas de recebimento, parcelas da ROL, preparo, pp&m e corretagem são distribuídos pelos meses com as mesmas regras do Bloco 2 (função `ci_dist`):

| `_modo` | Forma | O que se informa | Valor bruto de cada mês |
|---|---|---|---|
| 1 | igual | total e meses | total ÷ quantidade de meses |
| 2 | percentual | um % por mês | total × % do mês |
| 3 | valores por período | um valor por mês | valor informado |

Depois, arredondamento do item (`_arr`) com ajuste no último mês. Sinal positivo para receitas e negativo para contas.

Exemplo (Caso 6, entrada do lançamento): total 15% × 29.400 = 4.410; meses 6 a 9; igual; {1, 10, 1}. 4.410 ÷ 4 = 1.102,5 → 1.110 nos meses 6 a 8; mês 9 = 4.410 − 3.330 = 1.080.

## Estrutura do modo 1

### Lote de vendas (até 4)

Parte das unidades vendida num momento, com sua forma de recebimento.

| Dado | Opções |
|---|---|
| nome | livre (ex.: "lançamento", "entrega", "investidor") |
| preço do lote | 1 = valor total; 2 = nº de unidades × preço unitário; 3 = % das unidades (velov) × preço total do empreendimento |
| desconto | % sobre o preço do lote; padrão 0 |
| parcelas de recebimento | até 3 por lote |
| pp&m do lote | não tem; valor; ou % da RBV |
| corretagem | paga corretagem? sim/não. Se sim: % do preço do lote (com desconto) |

### Parcela de recebimento (até 3 por lote)

| Dado | Formato |
|---|---|
| % do preço do lote | número; as parcelas do lote somam 100% |
| meses | lista de meses, um a um |
| distribuição | igual, percentual ou valores por período |
| arredondamento | lista `_arr` |

Cada parcela é distribuída pelos meses (`ci_dist`), com total = % × preço do lote.

### Contas conexas

| Conta | Valor | Quando | Distribuição |
|---|---|---|---|
| preparo da comercialização (geral, opcional) | valor total | meses informados | igual, percentual ou valores por período |
| pp&m geral (opcional) | valor ou % da RBV | meses informados | igual, percentual ou valores por período |
| pp&m do lote (opcional) | valor ou % da RBV | meses informados | igual, percentual ou valores por período |
| corretagem do lote (opcional) | % × preço do lote | meses informados (os da entrada, no Caso 6; o mês da venda, nas provas de 2021) | igual, percentual ou valores por período |
| impostos | % da receita | mês de cada recebimento | regra própria (abaixo) |

RBV (receita bruta de vendas) = soma dos preços dos lotes, sem desconto.

pp&m do lote: despesa da campanha de venda de um lote (Caso 6: lançamento, 840 nos meses 6 a 9; entrega, 630 nos meses 15 a 18). pp&m geral: despesa do empreendimento inteiro, sem ligação com lote (Prova 2 de 2021: 4,5% da RBV no mês 4). A conta é a mesma; muda só a coluna em que aparece.

### Regra dos impostos

Os impostos não têm total nem meses próprios: saem da coluna de receita (Caso 6, item xii: "4,0% da receita de vendas, pagas na curva da receita").

1. Base: receita recebida no mês (soma das parcelas de todos os lotes), sem descontar pp&m nem corretagem.
2. Imposto do mês = arredondar(% × receita do mês).
3. Com ajuste: o último mês com receita recebe % × receita total − soma dos impostos dos outros meses.

Exemplo (Caso 6, 4%, {1, 1, 1}): 4% × 1.110 = 44,4 → 45 (meses 6 a 8); 4% × 1.080 = 43,2 → 44 (mês 9); 4% × 380 = 15,2 → 16 (meses 15 a 17); 4% × 372 = 14,88 → 15 (mês 18). Total = 4% × 42.000 = 1.680; soma dos meses 6 a 18 = 242; mês 19 = 1.680 − 242 = 1.438.

## Variáveis

Mesmas regras de nome do Bloco 2. Prefixo `cv_` (comercialização, venda). `l` = número do lote (1 a 4); `p` = número da parcela (1 a 3). Conferido contra o índice do Reference Guide.

Arredondamento de cada item numa lista de 3 elementos, `_arr` = {método, múltiplo, ajuste}, com os mesmos códigos do Bloco 2 (método: 0 = exato, 1 = para cima, 2 = para baixo, 3 = mais próximo; ajuste: 1 = sim, 0 = não). Padrão: {1, 1, 1}.

Distribuição (`_modo`): 1 = igual, 2 = percentual, 3 = valores por período, como no Bloco 2.

### Entradas gerais

| Variável | Tipo | Conteúdo |
|---|---|---|
| `cv_modo` | número | 1 = detalhado, 2 = ROL informada |
| `cv_rol_forma` | número | modo 2: 1 = mês a mês, 2 = total e parcelas |
| `cv_rol` | lista | ROL mês a mês (forma 2a), N elementos |
| `cv_rol_total` | número | total da ROL (forma 2b) |
| `cv_rol_qtd_parc` | número | número de parcelas da ROL (1 a 3, forma 2b) |
| `cv_qtd_lotes` | número | número de lotes (1 a 4) |
| `cv_preco_total` | número | preço total do empreendimento (lotes na forma 3) |
| `cv_qtd_unid` | número | total de unidades (validação dos lotes na forma 2) |
| `cv_imp_pct` | número | % de impostos sobre a receita (ex.: 0,04) |
| `cv_imp_arr` | lista | arredondamento dos impostos |

### Preparo da comercialização e pp&m geral

| Variável | Tipo | Conteúdo |
|---|---|---|
| `cv_prep_total` | número | total do preparo; 0 = não tem |
| `cv_prep_mes` | lista | meses |
| `cv_prep_modo` | número | distribuição |
| `cv_prep_param` | lista | percentuais ou valores; `{}` no modo 1 |
| `cv_prep_arr` | lista | arredondamento |
| `cv_ppmg_tipo` | número | 0 = não tem, 1 = valor, 2 = % da RBV |
| `cv_ppmg_valor` | número | valor (tipo 1) ou % da RBV em decimal (tipo 2, ex.: 0,045) |
| `cv_ppmg_mes` | lista | meses |
| `cv_ppmg_modo` | número | distribuição |
| `cv_ppmg_param` | lista | percentuais ou valores |
| `cv_ppmg_arr` | lista | arredondamento |

### Lote l

| Variável | Tipo | Conteúdo |
|---|---|---|
| `cv_nome_l` | texto | nome do lote |
| `cv_forma_l` | número | 1 = valor total, 2 = unidades × preço unitário, 3 = % das unidades × preço total |
| `cv_valor_l` | número | valor total (forma 1), nº de unidades (forma 2) ou % das unidades em decimal (forma 3, ex.: 0,70) |
| `cv_unit_l` | número | preço unitário (forma 2) |
| `cv_desc_l` | número | desconto (ex.: 0,05); 0 = sem desconto |
| `cv_qtd_parc_l` | número | número de parcelas (1 a 3) |
| `cv_ppm_tipo_l` | número | 0 = não tem, 1 = valor, 2 = % da RBV |
| `cv_ppm_valor_l` | número | valor (tipo 1) ou % da RBV em decimal (tipo 2, ex.: 0,045) |
| `cv_ppm_mes_l` | lista | meses |
| `cv_ppm_modo_l` | número | distribuição |
| `cv_ppm_param_l` | lista | percentuais ou valores |
| `cv_ppm_arr_l` | lista | arredondamento |
| `cv_cor_tem_l` | número | 1 = paga corretagem, 0 = não paga |
| `cv_cor_pct_l` | número | % sobre o preço do lote com desconto (ex.: 0,045) |
| `cv_cor_mes_l` | lista | meses |
| `cv_cor_modo_l` | número | distribuição |
| `cv_cor_param_l` | lista | percentuais ou valores |
| `cv_cor_arr_l` | lista | arredondamento |

### Parcela p do lote l

| Variável | Tipo | Conteúdo |
|---|---|---|
| `cv_pct_l_p` | número | % do preço do lote (ex.: 0,15) |
| `cv_mes_l_p` | lista | meses |
| `cv_modo_l_p` | número | distribuição |
| `cv_param_l_p` | lista | percentuais ou valores |
| `cv_arr_l_p` | lista | arredondamento |

### Parcela p da ROL (forma 2b)

| Variável | Tipo | Conteúdo |
|---|---|---|
| `cv_rol_pct_p` | número | % do total da ROL (ex.: 0,22) |
| `cv_rol_mes_p` | lista | meses |
| `cv_rol_modo_p` | número | distribuição |
| `cv_rol_param_p` | lista | percentuais ou valores |
| `cv_rol_arr_p` | lista | arredondamento |

### Saídas

| Variável | Tipo | Conteúdo |
|---|---|---|
| `cv_preco_l` | número | preço do lote l, com desconto |
| `cv_rbv` | número | receita bruta de vendas (sem desconto) |
| `cv_prep_col` | lista | coluna do preparo (negativa) |
| `cv_ppmg_col` | lista | coluna da pp&m geral (negativa) |
| `cv_rec_l_p` | lista | coluna da parcela p do lote l (positiva) |
| `cv_rlote_l` | lista | receita bruta do lote l: soma das parcelas do lote, mês a mês (positiva) |
| `cv_ppm_col_l` | lista | coluna da pp&m do lote l (negativa) |
| `cv_cor_col_l` | lista | coluna da corretagem do lote l (negativa) |
| `cv_ppm_tot` | lista | pp&m total, mês a mês: pp&m geral + pp&m de todos os lotes (negativa) |
| `cv_cor_tot` | lista | corretagem total, mês a mês: soma das corretagens dos lotes (negativa) |
| `cv_receita` | lista | soma das parcelas de todos os lotes, mês a mês |
| `cv_fluxo` | lista | fluxo das vendas (receitas + contas conexas, sem impostos) |
| `cv_imp_col` | lista | impostos (negativa) |
| `cv_rol_col_p` | lista | coluna da parcela p da ROL (forma 2b) |
| `cv_rec_liq` | lista | receita de vendas depois de impostos |
| `cv_totais` | lista | TOTAL de cada coluna, na ordem do quadro |
| `cv_perc` | lista | % de cada coluna sobre o TOTAL de `cv_rec_liq` |

Colunas e itens não usados = lista de N zeros.

### Funções da biblioteca `pcc3412`

| Função | Retorno |
|---|---|
| `ci_dist(tot,meses,modo,par,n,met,mult,aju)` | (Bloco 2) coluna de uma parcela ou conta conexa |
| `cv_imp(rec,pct,met,mult,aju)` | coluna de impostos, negativa, a partir da coluna de receita `rec` |

## Cálculo (modo 2)

- Forma 2a: `cv_rec_liq` = `cv_rol`.
- Forma 2b: cada parcela: `ci_dist` com total = % da parcela × `cv_rol_total`, sinal positivo; `cv_rec_liq` = soma das parcelas.

## Cálculo (modo 1)

1. Preço de cada lote:
   - forma 1: valor informado
   - forma 2: unidades × preço unitário
   - forma 3: % das unidades × `cv_preco_total`
   - com desconto: preço × (1 − desconto)
2. RBV = soma dos preços dos lotes, sem desconto.
3. Cada parcela: `ci_dist` com total = % da parcela × preço do lote (com desconto), sinal positivo.
4. Preparo e pp&m: `ci_dist` com o total (valor, ou % × RBV), sinal negativo.
5. Corretagem do lote (se tiver): `ci_dist` com total = % × preço do lote (com desconto), sinal negativo.
6. `cv_rlote_l` = soma das parcelas do lote l, mês a mês; `cv_receita` = soma das parcelas de todos os lotes, mês a mês.
7. `cv_fluxo` = `cv_receita` + preparo + pp&m + corretagens.
8. Impostos (`cv_imp`), pela regra dos impostos, com sinal negativo.
9. `cv_rec_liq` = `cv_fluxo` + `cv_imp_col`.
10. TOTAL de cada coluna = soma dos meses 1 a N; % = TOTAL da coluna / TOTAL de `cv_rec_liq`.

Item com um único mês: o valor do mês é o total, sem arredondamento.

## Saída

| mês | preparo | pp&m geral | lote l: parcelas, pp&m, corretagem | fluxo das vendas | impostos | receita de vendas depois de impostos |
|---|---|---|---|---|---|---|
| TOTAL | | | | | | |
| % | | | | | | 100% |
| 1 ... N | | | | | | |

## Validações (no Lua)

Se alguma falhar, nada é calculado; a mensagem indica o lote, a parcela ou a conta e o problema.

1. Modo informado. Modo 2, forma 2a: quantidade de valores = N; mostrar a soma da ROL. Forma 2b: total informado; % das parcelas somam 100%.
2. Número de lotes de 1 a 4; parcelas por lote de 1 a 3.
3. Preço de cada lote informado conforme a forma escolhida (forma 2 exige preço unitário; forma 3 exige `cv_preco_total`).
4. Lotes na forma 3: % das unidades somam 100%. Lotes na forma 2: soma das unidades = `cv_qtd_unid`, se informado.
5. Em cada lote, % das parcelas somam 100% (tolerância 1e-9).
6. Meses inteiros, entre 1 e N, sem repetição dentro do item.
7. Percentuais e valores de cada item: mesmas validações 4 e 5 do Bloco 2.
8. Corretagem com "sim": % e meses informados. pp&m com tipo 1 ou 2: valor e meses informados.
9. `cv_imp_pct` informado.

## Casos de teste

### T1: Caso 6 (Resolução Completa, p. 103)

Entradas: modo 1; N = 19; impostos 4%, `cv_imp_arr` = {1, 1, 1}.

Preparo: 840, meses 3 a 6, igual, padrão.

| Lote | Preço | Parcelas | pp&m do lote | Corretagem |
|---|---|---|---|---|
| lançamento | 29.400 (forma 1) ou 70% × 42.000 (forma 3) | 15%, meses 6 a 9, igual, {1, 10, 1}; 85%, mês 19 | valor 840, meses 6 a 9, igual | sim, 4,5%, meses 6 a 9, igual, {1, 10, 1} |
| entrega | 12.600 (forma 1) ou 30% × 42.000 (forma 3) | 12%, meses 15 a 18, igual, {1, 10, 1}; 88%, mês 19 | valor 630, meses 15 a 18, igual, {1, 10, 1} | sim, 4,5%, meses 15 a 18, igual, {1, 10, 1} |

Esperado:

- preparo: (210) nos meses 3 a 6
- lançamento: entrada 1.110 (6 a 8), 1.080 (9); repasse 24.990 (19); pp&m (210) (6 a 9); corretagem (340) (6 a 8), (303) (9)
- entrega: entrada 380 (15 a 17), 372 (18); repasse 11.088 (19); pp&m (160) (15 a 17), (150) (18); corretagem (150) (15 a 17), (117) (18)
- fluxo das vendas: (210) (3 a 5), 350 (6), 560 (7 e 8), 567 (9), 70 (15 a 17), 105 (18), 36.078 (19)
- impostos: (45) (6 a 8), (44) (9), (16) (15 a 17), (15) (18), (1.438) (19)
- depois de impostos: (210) (3 a 5), 305 (6), 515 (7 e 8), 523 (9), 54 (15 a 17), 90 (18), 34.640 (19)
- TOTAL: preparo (840); lançamento 4.410, 24.990, (840), (1.323); entrega 1.512, 11.088, (630), (567); fluxo 37.800; impostos (1.680); depois de impostos 36.120
- %: −2,33; 12,21; 69,19; −2,33; −3,66; 4,19; 30,70; −1,74; −1,57; 104,65; −4,65; 100,00 (a resolução mostra 104,66 e −4,66)

### T2: Prova 2 de 2021, item 4a (valores calculados, sem gabarito)

Entradas: modo 1; N = 18; 100 unidades; impostos 4%.

pp&m geral: % da RBV, 4,5%, mês 4.

| Lote | Preço | Parcelas | Corretagem |
|---|---|---|---|
| mês 4 | forma 2: 50 × 450 | 30%, mês 4; 70%, mês 18 | sim, 4%, mês 4 |
| mês 18 | forma 2: 50 × 450 | 100%, mês 18 | sim, 4%, mês 18 |

Esperado:

- RBV = 45.000; pp&m (2.025) no mês 4
- mês 4: receita 6.750; corretagem (900); impostos (270); depois de impostos 3.555
- mês 18: receita 38.250; corretagem (900); impostos (1.530); depois de impostos 35.820
- TOTAL: receita 45.000; fluxo 41.175; impostos (1.800); depois de impostos 39.375

### T3: Prova 2 de 2021, item 4b (valores calculados, sem gabarito)

Igual ao T2, com o lote "mês 18" renomeado "investidor" e desconto de 5%.

Esperado:

- preço do lote investidor = 21.375; RBV continua 45.000; pp&m (2.025)
- mês 18: receita 37.125; impostos (1.485)
- com corretagem: corretagem (855); depois de impostos no mês 18 = 34.785
- sem corretagem: depois de impostos no mês 18 = 35.640
- TOTAL de impostos: (1.755)

### T4: Caso 4 (Resolução Completa, p. 56)

Entradas: modo 2; N = 21; ROL = {294, 497, 278, 504, 515, 486, 267, 465, 278, 375, 436, 395, 261, 373, 433, 331, 258, 0, 0, 22854, 0}.

Esperado: `cv_rec_liq` = ROL informada; soma 29.300.

### T5: Caso 4, forma 2b (Lista Completa, p. 15)

Entradas: modo 2, forma 2b; N = 21; total 29.300.

| Parcela | % | Meses | Distribuição |
|---|---|---|---|
| receita até as chaves | 22% | 1 a 17 | valores: 294, 497, 278, 504, 515, 486, 267, 465, 278, 375, 436, 395, 261, 373, 433, 331, 258 |
| repasses | 78% | 20 | igual |

Esperado: parcela 1 = 6.446 (soma dos valores confere com 22% × 29.300); parcela 2 = 22.854 no mês 20; `cv_rec_liq` igual ao T4.

## Pendências

1. Corretagem do Caso 6: a resolução distribui igualmente nos meses da entrada (330,75 → 340 com m = 10). A distribuição proporcional à entrada daria o mesmo resultado neste caso. Mantida a distribuição igual.
2. RBV sem desconto: segue o enunciado da Prova 2 de 2021 ("montante previsto da receita bruta de vendas"). Se a prova indicar outra base, informar a pp&m como valor (tipo 1).
3. Mesmas pendências de teste do Bloco 2 (atualização da planilha, variáveis entre Lua e planilha, `_` nos nomes), agora também com nomes de três partes, como `cv_param_1_3`, e com listas `_arr` gravadas pelo Lua.