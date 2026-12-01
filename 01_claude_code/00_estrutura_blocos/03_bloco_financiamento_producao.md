# Bloco 3: Fluxo de caixa do financiamento à produção

Monta o quadro do financiamento à produção: liberações, saldo devedor, juros mensais, pagamento do saldo devedor e movimentos mensais, em R$ mil nominais; os movimentos convertidos para R$ mil da moeda da base pelo deflator Ipca; e o total da implantação e do financiamento, em R$ mil da moeda da base.

Continua o Bloco 2: usa N (`ci_qtd_periodos`), a coluna de contas da implantação (`ci_soma`) e, opcionalmente, a distribuição de um item do Bloco 2.

Fontes: Caso 4 (Lista Completa, p. 15; Resolução Completa, p. 68); Caso 6 (Lista Completa, p. 29; Resolução Completa, p. 109); slide 72 (exemplo de financiamento para produção); Prova 2 de 2021 e Prova Substitutiva de 2021 (quadro 2).

## Divisão do trabalho

- Lua: tela de entrada, validações, mensagens e gravação das variáveis.
- TI-Basic (biblioteca `pcc3412`): liberações (`ci_dist`, do Bloco 2) e colunas do financiamento (`fp_col`).
- Lists & Spreadsheet: exibição do quadro final.

## Moeda de cada coluna

Linha do tempo (Caso 4):

```
mês 0 = base | mês 3 = contrato (12.700 nominais) | meses 5 a 19 = liberações | mês 20 = pagamento
```

| Coluna | Moeda |
|---|---|
| liberações, saldo devedor, juros, pagamento, movimento mensal | R$ mil nominais (reais correntes de cada mês) |
| deflator | (1 + inflação ao ano)^(k/12), contado do mês 0 |
| movimento mensal na base | R$ mil da moeda da base (mês 0) |
| total da implantação e do financiamento | R$ mil da moeda da base (mês 0) |

O mês do contrato só identifica o quadro e não entra na conta: o deflator conta do mês 0 (Caso 4, p. 68: deflator do mês 5 = 1,018510 = 1,045^(5/12)).

## Entradas

| # | Pergunta | Formato |
|---|---|---|
| 1 | Valor do financiamento | número > 0, R$ mil nominais |
| 2 | Mês do contrato | inteiro (informativo) |
| 3 | Origem dos meses de liberação | informar os meses, ou copiar os meses de um item do Bloco 2 com defasagem |
| 4 | Meses de liberação (se informar) | lista de meses, um a um |
| 5 | Item do Bloco 2 e defasagem em meses (se copiar) | inteiro de 1 a `ci_qtd_itens`; inteiro ≥ 0 |
| 6 | Forma de distribuição das liberações | igual (parcelas iguais), percentual, valores por período ou mesma distribuição do item copiado |
| 7 | Percentuais ou valores (se for o caso) | um por mês; aceita frações (ex.: 25/300) |
| 8 | Arredondamento das liberações | usar o padrão ou definir método, múltiplo e ajuste |
| 9 | TR | % ao ano (ex.: 2,5) |
| 10 | Juros | % ao ano equivalente (ex.: 12) |
| 11 | Inflação (Ipca) | % ao ano equivalente (ex.: 4,5) |
| 12 | Mês do pagamento do saldo devedor | inteiro |
| 13 | Arredondamento das contas de TR e juros | usar o padrão ou definir método e múltiplo |
| 14 | Conversão para a moeda da base | truncar (padrão) ou exato |

## Liberações

### Meses

- Informar: a lista digitada.
- Copiar do Bloco 2: meses do item escolhido (`ci_mes_i`) + defasagem. Ex.: Caso 4, custeio nos meses 3 a 17, defasagem 2 → liberações nos meses 5 a 19.

### Distribuição (`fp_modo`)

| `fp_modo` | Forma | Valor bruto de cada mês |
|---|---|---|
| 1 | igual (parcelas iguais) | valor do financiamento ÷ quantidade de meses de liberação |
| 2 | percentual | valor do financiamento × % do mês |
| 3 | valores por período | valor informado |
| 4 | mesma distribuição do item copiado (só com meses copiados) | item igual: como o modo 1; item percentual: os mesmos percentuais; item com valores: % = valor do mês ÷ total do item |

Depois, arredondamento das liberações (`fp_arr`), com ajuste no último mês, como no Bloco 2 (`ci_dist`). Sinal positivo. Padrão: {1, 1, 1}.

Exemplo (Sub de 2021, parcelas iguais): 14.500 ÷ 12 = 1.208,33 → 1.209 nos meses 6 a 16; mês 17 = 14.500 − 13.299 = 1.201.

## Cálculo das colunas, mês a mês (k = 1 a N)

Valores nominais:

1. Ajuste pela TR = saldo anterior × TR mensal, arredondado (`fp_arr_conta`). TR mensal = (1 + TR ao ano)^(1/12) − 1.
2. Juros do mês = (saldo anterior + ajuste) × juros mensal, arredondado (`fp_arr_conta`), com sinal negativo. Juros mensal = (1 + juros ao ano)^(1/12) − 1.
3. Saldo devedor = saldo anterior + ajuste + liberação do mês.
4. Pagamento: no mês do pagamento, o saldo devedor do mês, com sinal negativo; o saldo seguinte é zero.
5. Movimento mensal nominal = liberação + juros + pagamento.

Moeda da base:

6. Deflator = (1 + inflação ao ano)^(k/12).
7. Movimento na base = movimento nominal ÷ deflator, truncado (`fp_conv`).
8. Total da implantação e do financiamento = `ci_soma` + movimento na base.

Linha TOTAL de cada coluna, menos saldo devedor e deflator. Linha %: TOTAL da coluna ÷ valor do financiamento (Caso 4: juros −7,13%; pagamento −101,61%).

Exemplo (Caso 4, mês 6, p. 68): ajuste = 508 × 0,206% = 1,05 → 2; juros = (508 + 2) × 0,949% = 4,84 → (5); saldo = 508 + 2 + 508 = 1.018; movimento = 508 − 5 = 503 (nominal); na base = 503 ÷ 1,022252 = 492,05 → 492.

Arredondamento: ajuste e juros para cima e conversão truncada não estão escritos no material. A regra foi deduzida e conferida contra todas as linhas oficiais do Caso 4 (p. 68), do Caso 6 (p. 109) e do exemplo do slide 72.

## Variáveis

Mesmas regras de nome do Bloco 2. Prefixo `fp_`. Taxas em % ao ano, como no Bloco 1; percentuais de distribuição em decimal.

### Entradas

| Variável | Tipo | Conteúdo |
|---|---|---|
| `fp_valor` | número | valor do financiamento, R$ mil nominais |
| `fp_mes_contrato` | número | mês do contrato (informativo) |
| `fp_origem` | número | 1 = informar os meses; 2 = copiar de um item do Bloco 2 |
| `fp_item` | número | item do Bloco 2 (origem 2) |
| `fp_defasagem` | número | defasagem em meses (origem 2) |
| `fp_mes` | lista | meses de liberação (origem 1, ou calculados na origem 2) |
| `fp_modo` | número | 1 = igual, 2 = percentual, 3 = valores, 4 = mesma distribuição do item |
| `fp_param` | lista | percentuais ou valores; `{}` nos modos 1 e 4 |
| `fp_arr` | lista | arredondamento das liberações {método, múltiplo, ajuste}; padrão {1, 1, 1} |
| `fp_taxa_tr` | número | TR, % ao ano |
| `fp_taxa_juros` | número | juros, % ao ano equivalente |
| `fp_taxa_ipca` | número | inflação, % ao ano equivalente |
| `fp_mes_pag` | número | mês do pagamento do saldo devedor |
| `fp_arr_conta` | lista | arredondamento de TR e juros {método, múltiplo}; padrão {1, 1} |
| `fp_conv` | número | conversão para a base: 1 = truncar (padrão), 0 = exato |

No modo 4, o Lua converte a distribuição do item em percentuais e chama `ci_dist` no modo 2 (ou no modo 1, se o item for igual).

### Saídas

| Variável | Tipo | Conteúdo |
|---|---|---|
| `fp_lib` | lista | liberações, nominais |
| `fp_saldo` | lista | saldo devedor, nominal |
| `fp_juros` | lista | juros mensais, nominais, negativos |
| `fp_pag` | lista | pagamento do saldo devedor, nominal, negativo |
| `fp_mov_nom` | lista | movimento mensal, nominal |
| `fp_deflator` | lista | deflator Ipca |
| `fp_mov_base` | lista | movimento mensal, moeda da base |
| `fp_total_base` | lista | total da implantação e do financiamento, moeda da base |
| `fp_totais` | lista | TOTAL de liberações, juros, pagamento, movimento nominal, movimento na base e total |
| `fp_perc` | lista | % de liberações, juros, pagamento e movimento nominal sobre o valor do financiamento |

Todas as listas com N elementos (meses sem movimento = 0), menos `fp_totais` e `fp_perc`.

### Funções da biblioteca `pcc3412`

| Função | Retorno |
|---|---|
| `ci_dist(tot,meses,modo,par,n,met,mult,aju)` | (Bloco 2) liberações, chamada com o sinal invertido pelo Lua |
| `fp_col(lib,tr,jur,ipca,mpag,met,mult,conv,col)` | uma coluna, lista de N elementos; `tr`, `jur` e `ipca` em % ao ano (a função divide por 100): col = 1 saldo, 2 juros, 3 pagamento, 4 movimento nominal, 5 deflator, 6 movimento na base |

Uma coluna por chamada: o mecanismo usado (função que devolve uma lista) já foi confirmado no Student Software, tanto pelo Lua (`math.eval`) quanto na célula de fórmula de uma coluna da planilha. Se o Lua falhar na prova, a planilha monta o quadro sozinha com `=pcc3412\fp_col(...,col)`. O cálculo do saldo é refeito em cada chamada; para N de até cerca de 25 meses, o custo é pequeno.

`fp_total_base` = `ci_soma` + `fp_mov_base` (soma elemento a elemento, pelo `math.eval`).

## Validações (no Lua)

Se alguma falhar, nada é calculado; a mensagem indica o campo e o problema.

1. Bloco 2 calculado: `ci_qtd_periodos` e `ci_soma` existem.
2. `fp_valor` > 0; TR, juros e inflação informados.
3. Origem 2: item entre 1 e `ci_qtd_itens`; meses do item + defasagem ≤ N.
4. Meses de liberação inteiros, entre 1 e N, sem repetição.
5. Modo 2: quantidade de percentuais = quantidade de meses; soma = 100% (tolerância 1e-9). Modo 3: quantidade de valores = quantidade de meses; soma = `fp_valor`; se não fechar, mostrar a diferença. Modo 4: só com origem 2.
6. Mês do pagamento depois do último mês de liberação e ≤ N.

## Saída

| mês | liberações | saldo devedor | juros | pagamento | movimento nominal | deflator | movimento na base | total implantação + financiamento |
|---|---|---|---|---|---|---|---|---|
| TOTAL | | — | | | | — | | |
| % | 100% | — | | | | — | — | — |
| 1 ... N | | | | | | | | |

## Casos de teste

### T1: Caso 4 (Resolução Completa, p. 68)

Entradas: N = 21; valor 12.700; contrato no mês 3; origem 1, meses 5 a 19; modo 2: 0,04 ×3, 0,0625 ×4, 0,0925 ×4, 0,065 ×4; `fp_arr` {1, 1, 1}; TR 2,5; juros 12; Ipca 4,5; pagamento no mês 20; `fp_arr_conta` {1, 1}; truncar.

Esperado (nominal, exceto a última coluna):

| mês | liberação | saldo | juros | movimento nominal | movimento na base |
|---|---|---|---|---|---|
| 5 | 508 | 508 | − | 508 | 498 |
| 6 | 508 | 1.018 | (5) | 503 | 492 |
| 7 | 508 | 1.529 | (10) | 498 | 485 |
| 8 | 794 | 2.327 | (15) | 779 | 756 |
| 9 | 794 | 3.126 | (23) | 771 | 745 |
| 10 | 794 | 3.927 | (30) | 764 | 736 |
| 11 | 794 | 4.730 | (38) | 756 | 726 |
| 12 | 1.175 | 5.915 | (45) | 1.130 | 1.081 |
| 13 | 1.175 | 7.103 | (57) | 1.118 | 1.065 |
| 14 | 1.175 | 8.293 | (68) | 1.107 | 1.051 |
| 15 | 1.175 | 9.486 | (79) | 1.096 | 1.037 |
| 16 | 826 | 10.332 | (91) | 735 | 693 |
| 17 | 826 | 11.180 | (99) | 727 | 683 |
| 18 | 826 | 12.030 | (107) | 719 | 673 |
| 19 | 822 | 12.877 | (115) | 707 | 659 |
| 20 | − | 12.904 | (123) | (13.027) | (12.105) |

- pagamento: (12.904) no mês 20
- TOTAL: liberações 12.700; juros (905); pagamento (12.904); movimento nominal (1.109); na base (725)
- %: 100%; −7,13%; −101,61%

### T2: Caso 6 (Resolução Completa, p. 109)

Entradas: N = 19; valor 14.600; contrato no mês 6; origem 2, item construção do Bloco 2 (T1 do Bloco 2, meses 6 a 17), defasagem 1, modo 4; `fp_arr` {2, 1, 1} (para baixo: a resolução usa 1.216, não 1.217); TR 2,5; juros 12; Ipca 4 (a resolução usa 4,00%; o enunciado diz 3,5%: seguida a resolução, por decisão do usuário); pagamento no mês 19.

Esperado:

| mês | liberação | saldo | juros | movimento nominal | movimento na base |
|---|---|---|---|---|---|
| 7 | 584 | 584 | − | 584 | 570 |
| 8 | 584 | 1.170 | (6) | 578 | 563 |
| 9 | 584 | 1.757 | (12) | 572 | 555 |
| 10 | 1.216 | 2.977 | (17) | 1.199 | 1.160 |
| 11 | 1.216 | 4.200 | (29) | 1.187 | 1.145 |
| 12 | 1.216 | 5.425 | (40) | 1.176 | 1.130 |
| 13 | 1.800 | 7.237 | (52) | 1.748 | 1.675 |
| 14 | 1.800 | 9.052 | (69) | 1.731 | 1.653 |
| 15 | 1.800 | 10.871 | (87) | 1.713 | 1.631 |
| 16 | 1.265 | 12.159 | (104) | 1.161 | 1.101 |
| 17 | 1.265 | 13.450 | (116) | 1.149 | 1.086 |
| 18 | 1.270 | 14.748 | (128) | 1.142 | 1.076 |
| 19 | − | 14.779 | (141) | (14.920) | (14.021) |

- TOTAL: liberações 14.600; juros (801); pagamento (14.779); movimento nominal (980); na base (676)
- total da implantação e do financiamento (com o T1 do Bloco 2): (30.836), calculado

### T3: Prova 2 de 2021, quadro 2 (valores calculados, sem gabarito)

Entradas: N = 18; valor 13.300; contrato no mês 4; origem 2, item construção do Bloco 2 (T4 do Bloco 2, meses 5 a 16), defasagem 1, modo 4; `fp_arr` {1, 1, 1}; TR 2,5; juros 11; Ipca 3; pagamento no mês 18.

Esperado:

- liberações: 532 (6 a 8), 1.064 (9 a 11), 1.596 (12 a 14), 1.241 (15 e 16), 1.242 (17)
- mês 7: saldo 1.066; juros (5); movimento nominal 527; na base 517
- mês 18: saldo 13.461; juros (118); pagamento (13.461); movimento nominal (13.579); na base (12.990)
- TOTAL: juros (664); pagamento (13.461); movimento nominal (825); na base (623)
- total da implantação e do financiamento (com o T4 do Bloco 2): (34.923)

### T4: Prova Substitutiva de 2021, quadro 2 (valores calculados, sem gabarito)

Entradas: N = 18; valor 14.500; contrato no mês 4; origem 1, meses 6 a 17; modo 1 (parcelas iguais); `fp_arr` {1, 1, 1}; TR 3; juros 12; Ipca 4,2; pagamento no mês 18.

Esperado:

- liberações: 1.209 (6 a 16), 1.201 (17)
- mês 7: saldo 2.421; juros (12); movimento nominal 1.197; na base 1.168
- mês 18: saldo 14.741; juros (140); pagamento (14.741); movimento nominal (14.881); na base (13.990)
- TOTAL: juros (912); pagamento (14.741); movimento nominal (1.153); na base (793)
- total da implantação e do financiamento (com o T3 do Bloco 2): (38.493)

Variante: origem 2, item construção do Bloco 2 (T3 do Bloco 2, meses 5 a 16), defasagem 1, modo 1. Esperado: os mesmos valores.

## Pendências

1. Arredondamento de TR e juros para cima e conversão truncada: regra deduzida, conferida contra os valores oficiais (Caso 4, Caso 6, slide 72). Se uma prova mostrar outro comportamento, mudar `fp_arr_conta` ou `fp_conv`.
2. Teste no aparelho de tudo o que foi confirmado só no Student Software.