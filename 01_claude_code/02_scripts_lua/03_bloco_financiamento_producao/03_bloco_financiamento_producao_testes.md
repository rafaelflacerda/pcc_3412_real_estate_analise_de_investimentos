# Bateria de testes: Bloco 3, fluxo de caixa do financiamento à produção

Arquivos (nesta pasta): `03_bloco_financiamento_producao.tib` (biblioteca `pcc3412`: `fp_col`; usa `ci_arred` e `ci_dist` do Bloco 2) e `03_bloco_financiamento_producao.lua` (script).

Casos: T1 a T4 da estrutura do bloco (`01_claude_code/00_estrutura_blocos/03_bloco_financiamento_producao.md`), a variante do T4 e um cartão extra, fora da estrutura (modo 4 com item em valores).

Moedas: liberações, saldo devedor, juros, pagamento e movimento nominal em R$ mil nominais (reais correntes de cada mês); movimento na base e total da implantação e do financiamento em R$ mil da moeda da base (mês 0, pelo Ipca). Taxas em % ao ano.

Valores esperados gerados por simulação do algoritmo da estrutura (Python, 40 dígitos, fora do projeto). Os de T1 a T4 conferem com a estrutura; os oficiais são os do T1 (Caso 4, Resolução Completa, p. 68) e do T2 (Caso 6, p. 109).

Rode na ordem T1, T2, T3, T4, variante do T4 e cartão extra. Cada cartão diz o que calcular antes no Bloco 2, porque o Bloco 3 lê `ci_qtd_periodos` (N), `ci_soma` e, na origem 2, `ci_mes_i`, `ci_modo_i`, `ci_param_i` e `ci_total_i`.

| Teste | Bloco 2 antes | N | Origem e modo |
|---|---|---|---|
| T1 | item fictício | 21 | 1, modo 2 |
| T2 | itens do T1 do Bloco 2, com N = 19 | 19 | 2 (item 3), modo 4 |
| T3 | T4 do Bloco 2 | 18 | 2 (item 2), modo 4 |
| T4 | T3 do Bloco 2 | 18 | 1, modo 1 |
| Variante do T4 | T3 do Bloco 2 (o mesmo do T4) | 18 | 2 (item 2), modo 1 |
| Extra | T3 do Bloco 2 (o mesmo do T4) | 18 | 2 (item 1), modo 4 |

## Antes de começar

- Biblioteca `pcc3412.tns` em MyLib com `ci_arred`, `ci_dist` e `fp_col`, e Refresh Libraries feito.
- Documento `bloco_03.tns`, tudo no problema 1:
  - página 1.1: script do Bloco 2;
  - página 1.2: script do Bloco 3;
  - página 1.3: planilha do Bloco 3, colunas ligadas pela célula de fórmula (Var > Link To). Monte-a depois do primeiro Enter do T1, porque as listas `fp_*` precisam existir.

| Coluna | Lista | Linhas |
|---|---|---|
| A | `ci_meses` (do Bloco 2) | meses 1..N |
| B | `fp_lib` | meses 1..N |
| C | `fp_saldo` | meses 1..N |
| D | `fp_juros` | meses 1..N |
| E | `fp_pag` | meses 1..N |
| F | `fp_mov_nom` | meses 1..N |
| G | `fp_deflator` | meses 1..N |
| H | `fp_mov_base` | meses 1..N |
| I | `fp_total_base` | meses 1..N |
| J | `fp_rotulos` | 1 liberacoes, 2 juros, 3 pagamento, 4 mov nominal, 5 mov base, 6 implant + financ |
| K | `fp_totais` | idem |
| L | `fp_perc` | 1 a 4 |

Como digitar nos dois scripts:

- Tab ou seta para baixo: próximo campo (no último, passa à tela seguinte). Shift+Tab ou seta para cima: campo anterior. Setas para os lados: troca de tela. Enter: calcula, de qualquer tela.
- Os campos guardam o que foi digitado no teste anterior. Ao entrar num campo, o primeiro caractere digitado substitui o conteúdo inteiro: digite o valor da tabela mesmo que o campo já pareça certo.
- No Bloco 3, a Origem muda os campos da tela 1: origem 1 mostra Meses; origem 2 mostra Item e Defas. na mesma linha. Digite a Origem antes de passar ao campo seguinte.
- No Bloco 3, Arred. lib, Arr. contas e Conv. vazios valem o padrão entre parênteses. Nos cartões eles vão digitados, para não depender do que ficou do teste anterior.
- Para esvaziar um campo: entre nele e apague com a tecla de apagar (⌫) até não sobrar nada.
- Decimal com ponto; listas separadas por vírgula, sem espaços.
- O número de casas do deflator (G) e de `fp_perc` (L) depende do formato de exibição do documento; aqui, 6 e 4 casas.

---

## T1: Caso 4 (Resolução Completa, p. 68)

### Antes, no Bloco 2 (página 1.1)

Item fictício, só para ter N = 21. O Caso 4 não tem contas da implantação.

| Tela | Campo | Digitar |
|---|---|---|
| Geral | Periodos N | `21` |
| Geral | Itens | `1` |
| Item 1 | Nome | `teste` |
| Item 1 | Total | `1000` |
| Item 1 | Modo | `1` |
| Item 1 | Meses | `1` |
| Item 1 | Arred. | `1,1,1` |

Enter. Esperado: faixa verde; `ci_soma` = −1000 no mês 1 e 0 nos demais.

### Digitar no Bloco 3 (página 1.2)

| Tela | Campo | Digitar |
|---|---|---|
| Liberacoes | Valor | `12700` |
| Liberacoes | Contrato | `3` |
| Liberacoes | Origem | `1` |
| Liberacoes | Meses | `5,6,7,8,9,10,11,12,13,14,15,16,17,18,19` |
| Liberacoes | Modo | `2` |
| Liberacoes | Percent. | `0.04,0.04,0.04,0.0625,0.0625,0.0625,0.0625,0.0925,0.0925,0.0925,0.0925,0.065,0.065,0.065,0.065` |
| Taxas e pagamento | Arred. lib | `1,1,1` |
| Taxas e pagamento | TR (%) | `2.5` |
| Taxas e pagamento | Juros (%) | `12` |
| Taxas e pagamento | Ipca (%) | `4.5` |
| Taxas e pagamento | Pagto mes | `20` |
| Taxas e pagamento | Arr. contas | `1,1` |
| Taxas e pagamento | Conv. | `1` |

Enter.

### Esperado no script

Faixa verde "Calculado. Listas fp_* gravadas." e tela Resultado:

```
N = 21   contrato mes 3   pagamento mes 20
                         TOTAL         %
Liberacoes               12700   100.00%
Juros                     -905    -7.13%
Pagamento               -12904  -101.61%
Mov. nominal             -1109    -8.73%
Mov. base                 -725
Implant. + financ.       -1725
```

Oficial (p. 68): 12.700; (905) e −7,13%; (12.904) e −101,61%; (1.109); (725). "Implant. + financ." = −1.000 do item fictício − 725.

### Esperado na planilha (21 linhas)

| Linha | A `ci_meses` | B `fp_lib` | C `fp_saldo` | D `fp_juros` | E `fp_pag` | F `fp_mov_nom` | G `fp_deflator` | H `fp_mov_base` | I `fp_total_base` |
|---|---|---|---|---|---|---|---|---|---|
| 1 | 1 | 0 | 0 | 0 | 0 | 0 | 1.003675 | 0 | -1000 |
| 2 | 2 | 0 | 0 | 0 | 0 | 0 | 1.007363 | 0 | 0 |
| 3 | 3 | 0 | 0 | 0 | 0 | 0 | 1.011065 | 0 | 0 |
| 4 | 4 | 0 | 0 | 0 | 0 | 0 | 1.014780 | 0 | 0 |
| 5 | 5 | 508 | 508 | 0 | 0 | 508 | 1.018510 | 498 | 498 |
| 6 | 6 | 508 | 1018 | -5 | 0 | 503 | 1.022252 | 492 | 492 |
| 7 | 7 | 508 | 1529 | -10 | 0 | 498 | 1.026009 | 485 | 485 |
| 8 | 8 | 794 | 2327 | -15 | 0 | 779 | 1.029779 | 756 | 756 |
| 9 | 9 | 794 | 3126 | -23 | 0 | 771 | 1.033564 | 745 | 745 |
| 10 | 10 | 794 | 3927 | -30 | 0 | 764 | 1.037362 | 736 | 736 |
| 11 | 11 | 794 | 4730 | -38 | 0 | 756 | 1.041174 | 726 | 726 |
| 12 | 12 | 1175 | 5915 | -45 | 0 | 1130 | 1.045000 | 1081 | 1081 |
| 13 | 13 | 1175 | 7103 | -57 | 0 | 1118 | 1.048840 | 1065 | 1065 |
| 14 | 14 | 1175 | 8293 | -68 | 0 | 1107 | 1.052694 | 1051 | 1051 |
| 15 | 15 | 1175 | 9486 | -79 | 0 | 1096 | 1.056563 | 1037 | 1037 |
| 16 | 16 | 826 | 10332 | -91 | 0 | 735 | 1.060446 | 693 | 693 |
| 17 | 17 | 826 | 11180 | -99 | 0 | 727 | 1.064343 | 683 | 683 |
| 18 | 18 | 826 | 12030 | -107 | 0 | 719 | 1.068254 | 673 | 673 |
| 19 | 19 | 822 | 12877 | -115 | 0 | 707 | 1.072179 | 659 | 659 |
| 20 | 20 | 0 | 12904 | -123 | -12904 | -13027 | 1.076119 | -12105 | -12105 |
| 21 | 21 | 0 | 0 | 0 | 0 | 0 | 1.080074 | 0 | 0 |

| Linha | J `fp_rotulos` | K `fp_totais` | L `fp_perc` |
|---|---|---|---|
| 1 | liberacoes | 12700 | 100 |
| 2 | juros | -905 | -7.1260 |
| 3 | pagamento | -12904 | -101.6063 |
| 4 | mov nominal | -1109 | -8.7323 |
| 5 | mov base | -725 | |
| 6 | implant + financ | -1725 | |

---

## T2: Caso 6 (Resolução Completa, p. 109)

### Antes, no Bloco 2 (página 1.1)

Os itens do T1 do Bloco 2 (Caso 6, p. 98), com N = 19 em vez de 17. Motivo: o financiamento vai além das contas da implantação. As liberações vão até o mês 18 e o pagamento do saldo devedor é no mês 19, e o N tem de cobrir o prazo inteiro, até o pagamento. Os meses 18 e 19 ficam com 0 nas contas da implantação.

| Tela | Campo | Digitar |
|---|---|---|
| Geral | Periodos N | `19` |
| Geral | Itens | `3` |

| Campo | Item 1 | Item 2 | Item 3 |
|---|---|---|---|
| Nome | `1` | `2` | `3` |
| Total | `10000` | `2160` | `18000` |
| Modo | `1` | `1` | `2` |
| Meses | `1` | `2,3,4,5` | `6,7,8,9,10,11,12,13,14,15,16,17` |
| Param. | (ignorado no modo 1) | (ignorado no modo 1) | `4/100,4/100,4/100,25/300,25/300,25/300,37/300,37/300,37/300,26/300,26/300,26/300` |
| Arred. | `1,1,1` | `1,1,1` | `1,1,1` |

Enter. Esperado: faixa verde; TOTAL das contas da implantação −30160.

### Digitar no Bloco 3 (página 1.2)

| Tela | Campo | Digitar |
|---|---|---|
| Liberacoes | Valor | `14600` |
| Liberacoes | Contrato | `6` |
| Liberacoes | Origem | `2` |
| Liberacoes | Item | `3` |
| Liberacoes | Defas. | `1` |
| Liberacoes | Modo | `4` |
| Liberacoes | Param. | (ignorado no modo 4) |
| Taxas e pagamento | Arred. lib | `2,1,1` |
| Taxas e pagamento | TR (%) | `2.5` |
| Taxas e pagamento | Juros (%) | `12` |
| Taxas e pagamento | Ipca (%) | `4` |
| Taxas e pagamento | Pagto mes | `19` |
| Taxas e pagamento | Arr. contas | `1,1` |
| Taxas e pagamento | Conv. | `1` |

Arred. lib para baixo (`2,1,1`): a resolução usa 1.216, não 1.217. Ipca 4: a resolução usa 4,00%; o enunciado diz 3,5% (seguida a resolução, por decisão do usuário).

Enter.

### Esperado no script

```
N = 19   contrato mes 6   pagamento mes 19
                         TOTAL         %
Liberacoes               14600   100.00%
Juros                     -801    -5.49%
Pagamento               -14779  -101.23%
Mov. nominal              -980    -6.71%
Mov. base                 -676
Implant. + financ.      -30836
```

Os % de juros, pagamento e movimento nominal não estão na estrutura: saem da regra "TOTAL da coluna ÷ valor do financiamento".

### Esperado na planilha (19 linhas: a planilha encolhe de 21 para 19)

| Linha | A `ci_meses` | B `fp_lib` | C `fp_saldo` | D `fp_juros` | E `fp_pag` | F `fp_mov_nom` | G `fp_deflator` | H `fp_mov_base` | I `fp_total_base` |
|---|---|---|---|---|---|---|---|---|---|
| 1 | 1 | 0 | 0 | 0 | 0 | 0 | 1.003274 | 0 | -10000 |
| 2 | 2 | 0 | 0 | 0 | 0 | 0 | 1.006558 | 0 | -540 |
| 3 | 3 | 0 | 0 | 0 | 0 | 0 | 1.009853 | 0 | -540 |
| 4 | 4 | 0 | 0 | 0 | 0 | 0 | 1.013159 | 0 | -540 |
| 5 | 5 | 0 | 0 | 0 | 0 | 0 | 1.016476 | 0 | -540 |
| 6 | 6 | 0 | 0 | 0 | 0 | 0 | 1.019804 | 0 | -720 |
| 7 | 7 | 584 | 584 | 0 | 0 | 584 | 1.023142 | 570 | -150 |
| 8 | 8 | 584 | 1170 | -6 | 0 | 578 | 1.026492 | 563 | -157 |
| 9 | 9 | 584 | 1757 | -12 | 0 | 572 | 1.029852 | 555 | -945 |
| 10 | 10 | 1216 | 2977 | -17 | 0 | 1199 | 1.033224 | 1160 | -340 |
| 11 | 11 | 1216 | 4200 | -29 | 0 | 1187 | 1.036606 | 1145 | -355 |
| 12 | 12 | 1216 | 5425 | -40 | 0 | 1176 | 1.040000 | 1130 | -1090 |
| 13 | 13 | 1800 | 7237 | -52 | 0 | 1748 | 1.043405 | 1675 | -545 |
| 14 | 14 | 1800 | 9052 | -69 | 0 | 1731 | 1.046821 | 1653 | -567 |
| 15 | 15 | 1800 | 10871 | -87 | 0 | 1713 | 1.050248 | 1631 | 71 |
| 16 | 16 | 1265 | 12159 | -104 | 0 | 1161 | 1.053686 | 1101 | -459 |
| 17 | 17 | 1265 | 13450 | -116 | 0 | 1149 | 1.057135 | 1086 | -474 |
| 18 | 18 | 1270 | 14748 | -128 | 0 | 1142 | 1.060596 | 1076 | 1076 |
| 19 | 19 | 0 | 14779 | -141 | -14779 | -14920 | 1.064068 | -14021 | -14021 |

| Linha | J `fp_rotulos` | K `fp_totais` | L `fp_perc` |
|---|---|---|---|
| 1 | liberacoes | 14600 | 100 |
| 2 | juros | -801 | -5.4863 |
| 3 | pagamento | -14779 | -101.2260 |
| 4 | mov nominal | -980 | -6.7123 |
| 5 | mov base | -676 | |
| 6 | implant + financ | -30836 | |

### Conferência na Calculator (mesmo problema)

Digite cada linha sozinha.

```
fp_mes
```
Esperado: `{7,8,9,10,11,12,13,14,15,16,17,18}` (meses 6 a 17 do item 3 + defasagem 1).

```
fp_param
```
Esperado: `{}` (lista vazia no modo 4).

---

## T3: Prova 2 de 2021, quadro 2 (valores calculados, sem gabarito)

### Antes, no Bloco 2 (página 1.1)

O T4 do Bloco 2.

| Tela | Campo | Digitar |
|---|---|---|
| Geral | Periodos N | `18` |
| Geral | Itens | `2` |

| Campo | Item 1 | Item 2 |
|---|---|---|
| Nome | `terreno, projetos e outros` | `3` |
| Total | `12300` | `22000` |
| Modo | `3` | `2` |
| Meses | `1,2,3,4` | `5,6,7,8,9,10,11,12,13,14,15,16` |
| Param. | `9000,1100,1100,1100` | `0.04,0.04,0.04,0.08,0.08,0.08,0.12,0.12,0.12,0.0933,0.0933,0.0934` |
| Arred. | `1,1,1` (ignorado no modo 3) | `1,1,1` |

Enter. Esperado: faixa verde; TOTAL das contas da implantação −34300.

### Digitar no Bloco 3 (página 1.2)

| Tela | Campo | Digitar |
|---|---|---|
| Liberacoes | Valor | `13300` |
| Liberacoes | Contrato | `4` |
| Liberacoes | Origem | `2` |
| Liberacoes | Item | `2` |
| Liberacoes | Defas. | `1` |
| Liberacoes | Modo | `4` |
| Liberacoes | Param. | (ignorado no modo 4) |
| Taxas e pagamento | Arred. lib | `1,1,1` |
| Taxas e pagamento | TR (%) | `2.5` |
| Taxas e pagamento | Juros (%) | `11` |
| Taxas e pagamento | Ipca (%) | `3` |
| Taxas e pagamento | Pagto mes | `18` |
| Taxas e pagamento | Arr. contas | `1,1` |
| Taxas e pagamento | Conv. | `1` |

Enter.

### Esperado no script

```
N = 18   contrato mes 4   pagamento mes 18
                         TOTAL         %
Liberacoes               13300   100.00%
Juros                     -664    -4.99%
Pagamento               -13461  -101.21%
Mov. nominal              -825    -6.20%
Mov. base                 -623
Implant. + financ.      -34923
```

### Esperado na planilha (18 linhas)

| Linha | A `ci_meses` | B `fp_lib` | C `fp_saldo` | D `fp_juros` | E `fp_pag` | F `fp_mov_nom` | G `fp_deflator` | H `fp_mov_base` | I `fp_total_base` |
|---|---|---|---|---|---|---|---|---|---|
| 1 | 1 | 0 | 0 | 0 | 0 | 0 | 1.002466 | 0 | -9000 |
| 2 | 2 | 0 | 0 | 0 | 0 | 0 | 1.004939 | 0 | -1100 |
| 3 | 3 | 0 | 0 | 0 | 0 | 0 | 1.007417 | 0 | -1100 |
| 4 | 4 | 0 | 0 | 0 | 0 | 0 | 1.009902 | 0 | -1100 |
| 5 | 5 | 0 | 0 | 0 | 0 | 0 | 1.012392 | 0 | -880 |
| 6 | 6 | 532 | 532 | 0 | 0 | 532 | 1.014889 | 524 | -356 |
| 7 | 7 | 532 | 1066 | -5 | 0 | 527 | 1.017392 | 517 | -363 |
| 8 | 8 | 532 | 1601 | -10 | 0 | 522 | 1.019901 | 511 | -1249 |
| 9 | 9 | 1064 | 2669 | -15 | 0 | 1049 | 1.022417 | 1026 | -734 |
| 10 | 10 | 1064 | 3739 | -24 | 0 | 1040 | 1.024938 | 1014 | -746 |
| 11 | 11 | 1064 | 4811 | -33 | 0 | 1031 | 1.027466 | 1003 | -1637 |
| 12 | 12 | 1596 | 6417 | -43 | 0 | 1553 | 1.030000 | 1507 | -1133 |
| 13 | 13 | 1596 | 8027 | -57 | 0 | 1539 | 1.032540 | 1490 | -1150 |
| 14 | 14 | 1596 | 9640 | -71 | 0 | 1525 | 1.035087 | 1473 | -580 |
| 15 | 15 | 1241 | 10901 | -85 | 0 | 1156 | 1.037640 | 1114 | -939 |
| 16 | 16 | 1241 | 12165 | -96 | 0 | 1145 | 1.040199 | 1100 | -954 |
| 17 | 17 | 1242 | 13433 | -107 | 0 | 1135 | 1.042764 | 1088 | 1088 |
| 18 | 18 | 0 | 13461 | -118 | -13461 | -13579 | 1.045336 | -12990 | -12990 |

| Linha | J `fp_rotulos` | K `fp_totais` | L `fp_perc` |
|---|---|---|---|
| 1 | liberacoes | 13300 | 100 |
| 2 | juros | -664 | -4.9925 |
| 3 | pagamento | -13461 | -101.2105 |
| 4 | mov nominal | -825 | -6.2030 |
| 5 | mov base | -623 | |
| 6 | implant + financ | -34923 | |

---

## T4: Prova Substitutiva de 2021, quadro 2 (valores calculados, sem gabarito)

### Antes, no Bloco 2 (página 1.1)

O T3 do Bloco 2. Ele vale também para a variante do T4 e para o cartão extra.

| Tela | Campo | Digitar |
|---|---|---|
| Geral | Periodos N | `18` |
| Geral | Itens | `2` |

| Campo | Item 1 | Item 2 |
|---|---|---|
| Nome | `terreno, projetos e outros` | `3` |
| Total | `13700` | `24000` |
| Modo | `3` | `2` |
| Meses | `1,2,3,4` | `5,6,7,8,9,10,11,12,13,14,15,16` |
| Param. | `10100,1200,1200,1200` | `0.04,0.04,0.04,0.08,0.08,0.08,0.12,0.12,0.12,0.0933,0.0933,0.0934` |
| Arred. | `1,1,1` (ignorado no modo 3) | `3,1,1` |

Enter. Esperado: faixa verde; TOTAL das contas da implantação −37700.

### Digitar no Bloco 3 (página 1.2)

| Tela | Campo | Digitar |
|---|---|---|
| Liberacoes | Valor | `14500` |
| Liberacoes | Contrato | `4` |
| Liberacoes | Origem | `1` |
| Liberacoes | Meses | `6,7,8,9,10,11,12,13,14,15,16,17` |
| Liberacoes | Modo | `1` |
| Liberacoes | Param. | (ignorado no modo 1) |
| Taxas e pagamento | Arred. lib | `1,1,1` |
| Taxas e pagamento | TR (%) | `3` |
| Taxas e pagamento | Juros (%) | `12` |
| Taxas e pagamento | Ipca (%) | `4.2` |
| Taxas e pagamento | Pagto mes | `18` |
| Taxas e pagamento | Arr. contas | `1,1` |
| Taxas e pagamento | Conv. | `1` |

Enter.

### Esperado no script

```
N = 18   contrato mes 4   pagamento mes 18
                         TOTAL         %
Liberacoes               14500   100.00%
Juros                     -912    -6.29%
Pagamento               -14741  -101.66%
Mov. nominal             -1153    -7.95%
Mov. base                 -793
Implant. + financ.      -38493
```

### Esperado na planilha (18 linhas)

| Linha | A `ci_meses` | B `fp_lib` | C `fp_saldo` | D `fp_juros` | E `fp_pag` | F `fp_mov_nom` | G `fp_deflator` | H `fp_mov_base` | I `fp_total_base` |
|---|---|---|---|---|---|---|---|---|---|
| 1 | 1 | 0 | 0 | 0 | 0 | 0 | 1.003434 | 0 | -10100 |
| 2 | 2 | 0 | 0 | 0 | 0 | 0 | 1.006881 | 0 | -1200 |
| 3 | 3 | 0 | 0 | 0 | 0 | 0 | 1.010339 | 0 | -1200 |
| 4 | 4 | 0 | 0 | 0 | 0 | 0 | 1.013808 | 0 | -1200 |
| 5 | 5 | 0 | 0 | 0 | 0 | 0 | 1.017290 | 0 | -960 |
| 6 | 6 | 1209 | 1209 | 0 | 0 | 1209 | 1.020784 | 1184 | 224 |
| 7 | 7 | 1209 | 2421 | -12 | 0 | 1197 | 1.024290 | 1168 | 208 |
| 8 | 8 | 1209 | 3636 | -24 | 0 | 1185 | 1.027808 | 1152 | -768 |
| 9 | 9 | 1209 | 4854 | -35 | 0 | 1174 | 1.031337 | 1138 | -782 |
| 10 | 10 | 1209 | 6075 | -47 | 0 | 1162 | 1.034879 | 1122 | -798 |
| 11 | 11 | 1209 | 7299 | -58 | 0 | 1151 | 1.038434 | 1108 | -1772 |
| 12 | 12 | 1209 | 8527 | -70 | 0 | 1139 | 1.042000 | 1093 | -1787 |
| 13 | 13 | 1209 | 9758 | -82 | 0 | 1127 | 1.045579 | 1077 | -1803 |
| 14 | 14 | 1209 | 10992 | -93 | 0 | 1116 | 1.049170 | 1063 | -1176 |
| 15 | 15 | 1209 | 12229 | -105 | 0 | 1104 | 1.052773 | 1048 | -1191 |
| 16 | 16 | 1209 | 13469 | -117 | 0 | 1092 | 1.056388 | 1033 | -1209 |
| 17 | 17 | 1201 | 14704 | -129 | 0 | 1072 | 1.060016 | 1011 | 1011 |
| 18 | 18 | 0 | 14741 | -140 | -14741 | -14881 | 1.063657 | -13990 | -13990 |

| Linha | J `fp_rotulos` | K `fp_totais` | L `fp_perc` |
|---|---|---|---|
| 1 | liberacoes | 14500 | 100 |
| 2 | juros | -912 | -6.2897 |
| 3 | pagamento | -14741 | -101.6621 |
| 4 | mov nominal | -1153 | -7.9517 |
| 5 | mov base | -793 | |
| 6 | implant + financ | -38493 | |

---

## Variante do T4: meses copiados do Bloco 2

### Antes, no Bloco 2

Nada: o T3 do Bloco 2 continua calculado desde o T4.

### Digitar no Bloco 3 (página 1.2)

Só a tela Liberacoes muda; a tela Taxas e pagamento fica como no T4.

| Tela | Campo | Digitar |
|---|---|---|
| Liberacoes | Valor | `14500` |
| Liberacoes | Contrato | `4` |
| Liberacoes | Origem | `2` |
| Liberacoes | Item | `2` |
| Liberacoes | Defas. | `1` |
| Liberacoes | Modo | `1` |

Enter.

### Esperado

O mesmo do T4, no script e na planilha: o item 2 (meses 5 a 16) com defasagem 1 dá os meses 6 a 17, e o modo 1 divide em parcelas iguais (1209 nos meses 6 a 16, 1201 no mês 17).

Conferência na Calculator (mesmo problema), uma linha por vez:

```
fp_mes
```
Esperado: `{6,7,8,9,10,11,12,13,14,15,16,17}`.

```
fp_item
```
Esperado: `2`.

```
fp_defasagem
```
Esperado: `1`.

---

## Cartão extra: modo 4 com item em valores (fora da estrutura)

Testa o caso sem exemplo na estrutura: o modo 4 copiando um item em valores. O Lua manda cada percentual como texto `valor/total` (`10100/13700`, `1200/13700`), e a TI faz a divisão. O risco é um resíduo antes do arredondamento para cima: 13700 × (1200/13700) virar 1200,0000000001 e sair 1201. Testa também o contrato vazio.

Parâmetros escolhidos para o teste (aprovados pelo usuário): item 1 do T3 do Bloco 2 (valores 10100, 1200, 1200, 1200 nos meses 1 a 4, total 13700), financiamento 13700, defasagem 0, `fp_arr` {1, 1, 1}, taxas do T4 e pagamento no mês 5. Os valores esperados são calculados, sem gabarito.

### Antes, no Bloco 2

Nada: o T3 do Bloco 2 continua calculado.

### Digitar no Bloco 3 (página 1.2)

| Tela | Campo | Digitar |
|---|---|---|
| Liberacoes | Valor | `13700` |
| Liberacoes | Contrato | vazio: entre no campo e apague com ⌫ até não sobrar nada; aparece "(opcional)" |
| Liberacoes | Origem | `2` |
| Liberacoes | Item | `1` |
| Liberacoes | Defas. | `0` |
| Liberacoes | Modo | `4` |
| Liberacoes | Param. | (ignorado no modo 4) |
| Taxas e pagamento | Arred. lib | `1,1,1` |
| Taxas e pagamento | TR (%) | `3` |
| Taxas e pagamento | Juros (%) | `12` |
| Taxas e pagamento | Ipca (%) | `4.2` |
| Taxas e pagamento | Pagto mes | `5` |
| Taxas e pagamento | Arr. contas | `1,1` |
| Taxas e pagamento | Conv. | `1` |

Enter.

### Esperado no script

```
N = 18   contrato mes -   pagamento mes 5
                         TOTAL         %
Liberacoes               13700   100.00%
Juros                     -457    -3.34%
Pagamento               -13818  -100.86%
Mov. nominal              -575    -4.20%
Mov. base                 -407
Implant. + financ.      -38107
```

O ponto principal: coluna B com 10100, 1200, 1200 e 1200 nos meses 1 a 4. Se aparecer 1201 ou 10101, houve resíduo antes do arredondamento para cima (anote).

### Esperado na planilha (18 linhas)

| Linha | A `ci_meses` | B `fp_lib` | C `fp_saldo` | D `fp_juros` | E `fp_pag` | F `fp_mov_nom` | G `fp_deflator` | H `fp_mov_base` | I `fp_total_base` |
|---|---|---|---|---|---|---|---|---|---|
| 1 | 1 | 10100 | 10100 | 0 | 0 | 10100 | 1.003434 | 10065 | -35 |
| 2 | 2 | 1200 | 11325 | -97 | 0 | 1103 | 1.006881 | 1095 | -105 |
| 3 | 3 | 1200 | 12553 | -108 | 0 | 1092 | 1.010339 | 1080 | -120 |
| 4 | 4 | 1200 | 13784 | -120 | 0 | 1080 | 1.013808 | 1065 | -135 |
| 5 | 5 | 0 | 13818 | -132 | -13818 | -13950 | 1.017290 | -13712 | -14672 |
| 6 | 6 | 0 | 0 | 0 | 0 | 0 | 1.020784 | 0 | -960 |
| 7 | 7 | 0 | 0 | 0 | 0 | 0 | 1.024290 | 0 | -960 |
| 8 | 8 | 0 | 0 | 0 | 0 | 0 | 1.027808 | 0 | -1920 |
| 9 | 9 | 0 | 0 | 0 | 0 | 0 | 1.031337 | 0 | -1920 |
| 10 | 10 | 0 | 0 | 0 | 0 | 0 | 1.034879 | 0 | -1920 |
| 11 | 11 | 0 | 0 | 0 | 0 | 0 | 1.038434 | 0 | -2880 |
| 12 | 12 | 0 | 0 | 0 | 0 | 0 | 1.042000 | 0 | -2880 |
| 13 | 13 | 0 | 0 | 0 | 0 | 0 | 1.045579 | 0 | -2880 |
| 14 | 14 | 0 | 0 | 0 | 0 | 0 | 1.049170 | 0 | -2239 |
| 15 | 15 | 0 | 0 | 0 | 0 | 0 | 1.052773 | 0 | -2239 |
| 16 | 16 | 0 | 0 | 0 | 0 | 0 | 1.056388 | 0 | -2242 |
| 17 | 17 | 0 | 0 | 0 | 0 | 0 | 1.060016 | 0 | 0 |
| 18 | 18 | 0 | 0 | 0 | 0 | 0 | 1.063657 | 0 | 0 |

| Linha | J `fp_rotulos` | K `fp_totais` | L `fp_perc` |
|---|---|---|---|
| 1 | liberacoes | 13700 | 100 |
| 2 | juros | -457 | -3.3358 |
| 3 | pagamento | -13818 | -100.8613 |
| 4 | mov nominal | -575 | -4.1971 |
| 5 | mov base | -407 | |
| 6 | implant + financ | -38107 | |

### Conferência na Calculator (mesmo problema)

```
fp_mes_contrato
```
Esperado: `"-"` (texto; antes era o número 4).

```
fp_mes
```
Esperado: `{1,2,3,4}`.

---

## No aparelho

Os mesmos casos, depois de transferir `pcc3412.tns` para a pasta MyLib da calculadora e `bloco_03.tns` para qualquer pasta, e de atualizar as bibliotecas (no manual: ctrl e depois menu, Student Software Guidebook, p. 439; no aparelho, ainda não usado).

Hipóteses que só o aparelho confirma:

- tab, as setas e enter chegam aos dois scripts (Lua API, 8.42, 8.3 e 8.20);
- as teclas de vírgula, ponto e ÷ (como `/`, nas frações do T2) chegam pelo `on.charIn`;
- a tecla del apaga o último caractere (`on.backspaceKey`, Lua API, 8.8), inclusive para esvaziar o Contrato no cartão extra;
- dois scripts no mesmo problema: o do Bloco 3 lê as variáveis gravadas pelo do Bloco 2;
- o tempo do Enter no Bloco 3 (uma chamada ao `ci_dist` e seis ao `fp_col`) é aceitável;
- o layout das duas telas de entrada e da tela Resultado cabe na tela, sem corte.

---

## Resultados

| Caso | Student Software | Aparelho | Observação |
|---|---|---|---|
| T1 script | | | |
| T1 planilha | | | |
| T2 script | | | |
| T2 planilha (encolhe de 21 para 19 linhas) | | | |
| T2 Calculator (`fp_mes`, `fp_param = {}`) | | | |
| T3 script | | | |
| T3 planilha | | | |
| T4 script | | | |
| T4 planilha | | | |
| Variante do T4 (igual ao T4) | | | |
| Variante Calculator (`fp_mes`, `fp_item`, `fp_defasagem`) | | | |
| Extra script (liberações sem resíduo) | | | |
| Extra planilha | | | |
| Extra Calculator (`fp_mes_contrato = "-"`) | | | |
