# Bateria de testes: Bloco 4, receita de vendas (comercialização)

Arquivos (nesta pasta): `04_bloco_receitas_vendas.tib` (biblioteca `pcc3412`: `cv_imp`; usa `ci_arred` e `ci_dist` do Bloco 2) e `04_bloco_receitas_vendas.lua` (script).

Casos: T1 a T5 da estrutura do bloco (`01_claude_code/00_estrutura_blocos/04_bloco_receitas_vendas.md`). O T1 tem uma variante com os preços na forma 3 (a estrutura dá as duas formas), e o T3 tem dois cartões: com corretagem (T3a) e sem corretagem (T3b) na venda ao investidor.

Moeda: todos os valores em R$ mil da moeda da base (pelo Ipca). Percentuais digitados em decimal (0.04 = 4%); `cv_perc` e `cv_q_perc` saem em %.

Valores esperados gerados por simulação do algoritmo da estrutura em frações exatas (Python, fora do projeto); as tabelas mês a mês foram inseridas neste cartão pelo próprio script de simulação, sem transcrição à mão. Os do T1 conferem com a resolução (Caso 6, Resolução Completa, p. 103), exceto o % do fluxo das vendas e dos impostos: a estrutura dá 104,65 e −4,65; a resolução mostra 104,66 e −4,66. T2, T3a e T3b conferem com a estrutura (valores calculados, sem gabarito); T4 e T5 conferem com a ROL do Caso 4 (Resolução Completa, p. 56).

Rode na ordem abaixo. Cada cartão diz o que calcular antes no Bloco 2, porque o Bloco 4 lê `ci_qtd_periodos` (N) e `ci_meses`, e o N tem de cobrir o prazo inteiro do quadro, até o último recebimento.

| Teste | Bloco 2 antes | N | Modo |
|---|---|---|---|
| T1 | itens do Caso 6 (T1 do Bloco 2), com N = 19 | 19 | 1, preços na forma 1 |
| Variante do T1 | o mesmo do T1 | 19 | 1, preços na forma 3 |
| T2 | T4 do Bloco 2 | 18 | 1, preços na forma 2, pp&m geral % da RBV |
| T3a | o mesmo do T2 | 18 | 1, desconto, com corretagem |
| T3b | o mesmo do T2 | 18 | 1, desconto, sem corretagem |
| T4 | item fictício | 21 | 2, forma 1 (ROL mês a mês) |
| T5 | o mesmo do T4 | 21 | 2, forma 2 (total e parcelas) |

## Antes de começar

- Biblioteca `pcc3412.tns` em MyLib com `ci_arred`, `ci_dist` e `cv_imp`, e Refresh Libraries feito.
- Documento `bloco_04.tns` (cópia de `bloco_03.tns`), tudo no problema 1: as páginas dos Blocos 2 e 3 e, depois delas, as três páginas do Bloco 4: script, planilha "quadro" e planilha "detalhe".
- Colunas ligadas pela célula de fórmula (Var > Link To).

Página "quadro":

| Coluna | Lista | Linhas |
|---|---|---|
| A | `ci_meses` (do Bloco 2) | meses 1..N |
| B | `cv_prep_col` | meses 1..N |
| C | `cv_ppm_tot` | meses 1..N |
| D a G | `cv_rlote_1` a `cv_rlote_4` | meses 1..N |
| H | `cv_cor_tot` | meses 1..N |
| I | `cv_imp_col` | meses 1..N |
| J | `cv_rec_liq` | meses 1..N |
| K | `cv_q_rotulos` | 9 rótulos |
| L | `cv_q_totais` | idem |
| M | `cv_q_perc` | idem |

Página "detalhe" (quando estiver pronta): A `ci_meses`; B `cv_prep_col`; C `cv_ppmg_col`; D a I lote 1 (`cv_rec_1_1`, `cv_rec_1_2`, `cv_rec_1_3`, `cv_rlote_1`, `cv_ppm_col_1`, `cv_cor_col_1`); J a O lote 2; P a U lote 3; V a AA lote 4; AB `cv_receita`; AC `cv_fluxo`; AD `cv_imp_col`; AE a AG `cv_rol_col_1` a `cv_rol_col_3`; AH `cv_rec_liq`; AI `cv_rotulos`; AJ `cv_totais`; AK `cv_perc`. Nos cartões, a página "detalhe" só tem as linhas de AI a AK com TOTAL diferente de 0; as colunas mês a mês coincidem com a página "quadro" e com os valores da estrutura.

Como digitar no Bloco 4:

- Tab ou seta para baixo: próximo campo (no último, passa à tela seguinte). Shift+Tab ou seta para cima: campo anterior. Setas para os lados: troca de tela. Enter: calcula, de qualquer tela. O título mostra a tela atual e o total ("3/7").
- Digite Modo, Forma, Lotes, Parc. e os campos de tipo (Prep., pp&m, Corr.) antes de seguir: eles montam as telas e acendem ou apagam os campos. Campos apagados são ignorados e a Tab os pula.
- Os campos guardam o que foi digitado no teste anterior. Ao entrar num campo, o primeiro caractere digitado substitui o conteúdo inteiro: digite o valor da tabela mesmo que o campo já pareça certo.
- Para esvaziar um campo: entre nele e apague com a tecla de apagar (⌫) até não sobrar nada.
- Decimal com ponto; listas separadas por vírgula, sem espaços. Percentuais em decimal.
- O número de casas dos % na planilha depende do formato de exibição do documento; aqui, até 4 casas.

---

## T1: Caso 6 (Resolução Completa, p. 103)

### Antes, no Bloco 2

Os itens do T1 do Bloco 2 (Caso 6, p. 98), com N = 19 em vez de 17: os repasses dos dois lotes caem no mês 19, e o N tem de cobrir o prazo inteiro do quadro. Os meses 18 e 19 ficam com 0 nas contas da implantação.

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

### Digitar no Bloco 4

| Tela | Campo | Digitar |
|---|---|---|
| Geral | Modo | `1` |
| Geral | Impostos | `0.04` |
| Geral | Arr. imp. | `1,1,1` |
| Geral | Lotes | `2` |
| Geral | Preco tot. | vazio |
| Geral | Unid. | vazio |
| Preparo e pp&m geral | Prep. | `840` |
| Preparo e pp&m geral | Modo | `1` |
| Preparo e pp&m geral | Arred. | `1,1,1` |
| Preparo e pp&m geral | Meses | `3,4,5,6` |
| Preparo e pp&m geral | pp&m | `0` (os demais campos do pp&m geral apagam) |

| Campo | Lote 1 | Lote 2 |
|---|---|---|
| Nome | `lancamento` | `entrega` |
| Forma | `1` | `1` |
| Parc. | `2` | `2` |
| Valor | `29400` | `12600` |
| Unit. | (apagado) | (apagado) |
| Desc. | `0` | `0` |
| pp&m | `1` | `1` |
| pp&m: Valor | `840` | `630` |
| pp&m: Modo | `1` | `1` |
| pp&m: Arr. | `1,1,1` | `1,10,1` |
| pp&m: Meses | `6,7,8,9` | `15,16,17,18` |
| Corr. | `1` | `1` |
| Corr.: Pct | `0.045` | `0.045` |
| Corr.: Modo | `1` | `1` |
| Corr.: Arr. | `1,10,1` | `1,10,1` |
| Corr.: Meses | `6,7,8,9` | `15,16,17,18` |

| Campo (tela "Lote l - parcelas") | Lote 1 | Lote 2 |
|---|---|---|
| P1 % | `0.15` | `0.12` |
| P1 Modo | `1` | `1` |
| P1 Arred. | `1,10,1` | `1,10,1` |
| P1 Meses | `6,7,8,9` | `15,16,17,18` |
| P2 % | `0.85` | `0.88` |
| P2 Modo | `1` | `1` |
| P2 Arred. | `1,1,1` | `1,1,1` |
| P2 Meses | `19` | `19` |

Enter.

### Esperado no script

Faixa verde "Calculado. Listas cv_* gravadas." e tela Resultado:

```
N = 19   RBV = 42000   R$ mil base
                                TOTAL         %
L1 lancamento                   29400    81.40%
L2 entrega                      12600    34.88%
Preparo                          -840    -2.33%
pp&m                            -1470    -4.07%
Corretagem                      -1890    -5.23%
Fluxo das vendas                37800   104.65%
Impostos                        -1680    -4.65%
Depois de impostos              36120   100.00%
```

Oficial (p. 103): preparo (840) e −2,33%; lançamento 4.410 + 24.990 = 29.400; entrega 1.512 + 11.088 = 12.600; pp&m (840) + (630); corretagem (1.323) + (567); fluxo das vendas 37.800 (a resolução mostra 104,66%); impostos (1.680) (a resolução mostra −4,66%); depois de impostos 36.120.

### Esperado na página "quadro" (19 linhas)

| Linha | A `ci_meses` | B `cv_prep_col` | C `cv_ppm_tot` | D `cv_rlote_1` | E `cv_rlote_2` | F `cv_rlote_3` | G `cv_rlote_4` | H `cv_cor_tot` | I `cv_imp_col` | J `cv_rec_liq` |
|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 3 | 3 | -210 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | -210 |
| 4 | 4 | -210 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | -210 |
| 5 | 5 | -210 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | -210 |
| 6 | 6 | -210 | -210 | 1110 | 0 | 0 | 0 | -340 | -45 | 305 |
| 7 | 7 | 0 | -210 | 1110 | 0 | 0 | 0 | -340 | -45 | 515 |
| 8 | 8 | 0 | -210 | 1110 | 0 | 0 | 0 | -340 | -45 | 515 |
| 9 | 9 | 0 | -210 | 1080 | 0 | 0 | 0 | -303 | -44 | 523 |
| 10 | 10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 11 | 11 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 12 | 12 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 13 | 13 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 14 | 14 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 15 | 15 | 0 | -160 | 0 | 380 | 0 | 0 | -150 | -16 | 54 |
| 16 | 16 | 0 | -160 | 0 | 380 | 0 | 0 | -150 | -16 | 54 |
| 17 | 17 | 0 | -160 | 0 | 380 | 0 | 0 | -150 | -16 | 54 |
| 18 | 18 | 0 | -150 | 0 | 372 | 0 | 0 | -117 | -15 | 90 |
| 19 | 19 | 0 | 0 | 24990 | 11088 | 0 | 0 | 0 | -1438 | 34640 |

| Linha | K `cv_q_rotulos` | L `cv_q_totais` | M `cv_q_perc` |
|---|---|---|---|
| 1 | preparo | -840 | -2.3256 |
| 2 | pp&m | -1470 | -4.0698 |
| 3 | L1 lancamento | 29400 | 81.3953 |
| 4 | L2 entrega | 12600 | 34.8837 |
| 5 | L3 - | 0 | 0 |
| 6 | L4 - | 0 | 0 |
| 7 | corretagem | -1890 | -5.2326 |
| 8 | impostos | -1680 | -4.6512 |
| 9 | depois de impostos | 36120 | 100 |

### Página "detalhe" (quando estiver pronta): linhas de AI a AK com TOTAL diferente de 0

| Linha | AI `cv_rotulos` | AJ `cv_totais` | AK `cv_perc` |
|---|---|---|---|
| 1 | preparo | -840 | -2.3256 |
| 3 | L1 parcela 1 | 4410 | 12.2093 |
| 4 | L1 parcela 2 | 24990 | 69.186 |
| 6 | L1 receita | 29400 | 81.3953 |
| 7 | L1 pp&m | -840 | -2.3256 |
| 8 | L1 corretagem | -1323 | -3.6628 |
| 9 | L2 parcela 1 | 1512 | 4.186 |
| 10 | L2 parcela 2 | 11088 | 30.6977 |
| 12 | L2 receita | 12600 | 34.8837 |
| 13 | L2 pp&m | -630 | -1.7442 |
| 14 | L2 corretagem | -567 | -1.5698 |
| 27 | receita total | 42000 | 116.2791 |
| 28 | fluxo das vendas | 37800 | 104.6512 |
| 29 | impostos | -1680 | -4.6512 |
| 33 | depois de impostos | 36120 | 100 |

### Conferência na Calculator (nome com três "_")

```
cv_rec_1_2
```

Esperado: 18 zeros e 24990 no mês 19.

---

## Variante do T1: preços na forma 3

Mesmo Bloco 2 do T1. No Bloco 4, mude só estes campos:

| Tela | Campo | Digitar |
|---|---|---|
| Geral | Preco tot. | `42000` |
| Lote 1 | Forma | `3` |
| Lote 1 | Valor | `0.7` |
| Lote 2 | Forma | `3` |
| Lote 2 | Valor | `0.3` |

Enter. Esperado: tela Resultado e página "quadro" iguais às do T1, sem resíduo (o preço `0.7*42000` é calculado pela TI; no Lua daria 29399,999999999996).

```
cv_preco_1
```

Esperado: 29400.

```
cv_rbv
```

Esperado: 42000.

---

## T2: Prova 2 de 2021, item 4a (valores calculados, sem gabarito)

### Antes, no Bloco 2

O T4 do Bloco 2 (Prova 2 de 2021, quadro 2), N = 18.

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

### Primeiro, a validação dos percentuais em decimal

No Bloco 4, tela Geral, digite Impostos `4` e tecle Enter.

Esperado: faixa vermelha "Impostos: em decimal, ex. 0.04 para 4%", foco no campo Impostos e nada gravado (a página "quadro" continua com as 19 linhas do T1).

### Digitar no Bloco 4

| Tela | Campo | Digitar |
|---|---|---|
| Geral | Modo | `1` |
| Geral | Impostos | `0.04` |
| Geral | Arr. imp. | `1,1,1` |
| Geral | Lotes | `2` |
| Geral | Preco tot. | esvaziar |
| Geral | Unid. | `100` |
| Preparo e pp&m geral | Prep. | `0` (os demais campos do preparo apagam) |
| Preparo e pp&m geral | pp&m | `2` |
| Preparo e pp&m geral | Valor | `0.045` |
| Preparo e pp&m geral | Modo | `1` |
| Preparo e pp&m geral | Arr. | `1,1,1` |
| Preparo e pp&m geral | Meses | `4` |

| Campo | Lote 1 | Lote 2 |
|---|---|---|
| Nome | `mes 4` | `mes 18` |
| Forma | `2` | `2` |
| Parc. | `2` | `1` |
| Valor (unidades) | `50` | `50` |
| Unit. | `450` | `450` |
| Desc. | `0` | `0` |
| pp&m | `0` | `0` |
| Corr. | `1` | `1` |
| Corr.: Pct | `0.04` | `0.04` |
| Corr.: Modo | `1` | `1` |
| Corr.: Arr. | `1,1,1` | `1,1,1` |
| Corr.: Meses | `4` | `18` |

| Campo (tela "Lote l - parcelas") | Lote 1 | Lote 2 |
|---|---|---|
| P1 % | `0.3` | `1` |
| P1 Modo | `1` | `1` |
| P1 Arred. | `1,1,1` | `1,1,1` |
| P1 Meses | `4` | `18` |
| P2 % | `0.7` | (apagado) |
| P2 Modo | `1` | (apagado) |
| P2 Arred. | `1,1,1` | (apagado) |
| P2 Meses | `18` | (apagado) |

Enter.

### Esperado no script

```
N = 18   RBV = 45000   R$ mil base
                                TOTAL         %
L1 mes 4                        22500    57.14%
L2 mes 18                       22500    57.14%
Preparo                             0     0.00%
pp&m                            -2025    -5.14%
Corretagem                      -1800    -4.57%
Fluxo das vendas                41175   104.57%
Impostos                        -1800    -4.57%
Depois de impostos              39375   100.00%
```

Conferência com a estrutura: RBV = 45.000; pp&m (2.025) no mês 4; mês 4: receita 6.750, corretagem (900), impostos (270), depois de impostos 3.555; mês 18: receita 38.250, corretagem (900), impostos (1.530), depois de impostos 35.820; TOTAL: fluxo 41.175, impostos (1.800), depois de impostos 39.375.

### Esperado na página "quadro" (encolhe de 19 para 18 linhas)

| Linha | A `ci_meses` | B `cv_prep_col` | C `cv_ppm_tot` | D `cv_rlote_1` | E `cv_rlote_2` | F `cv_rlote_3` | G `cv_rlote_4` | H `cv_cor_tot` | I `cv_imp_col` | J `cv_rec_liq` |
|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 4 | 4 | 0 | -2025 | 6750 | 0 | 0 | 0 | -900 | -270 | 3555 |
| 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 7 | 7 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 8 | 8 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 9 | 9 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 10 | 10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 11 | 11 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 12 | 12 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 13 | 13 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 14 | 14 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 15 | 15 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 16 | 16 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 17 | 17 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 18 | 18 | 0 | 0 | 15750 | 22500 | 0 | 0 | -900 | -1530 | 35820 |

| Linha | K `cv_q_rotulos` | L `cv_q_totais` | M `cv_q_perc` |
|---|---|---|---|
| 1 | preparo | 0 | 0 |
| 2 | pp&m | -2025 | -5.1429 |
| 3 | L1 mes 4 | 22500 | 57.1429 |
| 4 | L2 mes 18 | 22500 | 57.1429 |
| 5 | L3 - | 0 | 0 |
| 6 | L4 - | 0 | 0 |
| 7 | corretagem | -1800 | -4.5714 |
| 8 | impostos | -1800 | -4.5714 |
| 9 | depois de impostos | 39375 | 100 |

### Página "detalhe" (quando estiver pronta)

| Linha | AI `cv_rotulos` | AJ `cv_totais` | AK `cv_perc` |
|---|---|---|---|
| 2 | pp&m geral | -2025 | -5.1429 |
| 3 | L1 parcela 1 | 6750 | 17.1429 |
| 4 | L1 parcela 2 | 15750 | 40 |
| 6 | L1 receita | 22500 | 57.1429 |
| 8 | L1 corretagem | -900 | -2.2857 |
| 9 | L2 parcela 1 | 22500 | 57.1429 |
| 12 | L2 receita | 22500 | 57.1429 |
| 14 | L2 corretagem | -900 | -2.2857 |
| 27 | receita total | 45000 | 114.2857 |
| 28 | fluxo das vendas | 41175 | 104.5714 |
| 29 | impostos | -1800 | -4.5714 |
| 33 | depois de impostos | 39375 | 100 |

### Conferência na Calculator

```
cv_rbv
```

Esperado: 45000.

```
cv_ppmg_col
```

Esperado: −2025 no mês 4 e 0 nos demais (18 elementos).

---

## T3a: Prova 2 de 2021, item 4b, com corretagem (valores calculados, sem gabarito)

Mesmo Bloco 2 do T2. No Bloco 4, a partir do T2, mude só estes campos:

| Tela | Campo | Digitar |
|---|---|---|
| Lote 2 | Nome | `investidor` |
| Lote 2 | Desc. | `0.05` |
| Lote 2 | Corr. | `1` (como no T2) |

Enter.

### Esperado no script

```
N = 18   RBV = 45000   R$ mil base
                                TOTAL         %
L1 mes 4                        22500    58.69%
L2 investidor                   21375    55.75%
Preparo                             0     0.00%
pp&m                            -2025    -5.28%
Corretagem                      -1755    -4.58%
Fluxo das vendas                40095   104.58%
Impostos                        -1755    -4.58%
Depois de impostos              38340   100.00%
```

Conferência com a estrutura: preço do lote investidor 21.375; RBV continua 45.000 (sem desconto) e pp&m (2.025); mês 18: receita 37.125, corretagem (855), impostos (1.485), depois de impostos 34.785; TOTAL de impostos (1.755).

### Esperado na página "quadro"

| Linha | A `ci_meses` | B `cv_prep_col` | C `cv_ppm_tot` | D `cv_rlote_1` | E `cv_rlote_2` | F `cv_rlote_3` | G `cv_rlote_4` | H `cv_cor_tot` | I `cv_imp_col` | J `cv_rec_liq` |
|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 4 | 4 | 0 | -2025 | 6750 | 0 | 0 | 0 | -900 | -270 | 3555 |
| 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 7 | 7 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 8 | 8 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 9 | 9 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 10 | 10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 11 | 11 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 12 | 12 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 13 | 13 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 14 | 14 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 15 | 15 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 16 | 16 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 17 | 17 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 18 | 18 | 0 | 0 | 15750 | 21375 | 0 | 0 | -855 | -1485 | 34785 |

| Linha | K `cv_q_rotulos` | L `cv_q_totais` | M `cv_q_perc` |
|---|---|---|---|
| 1 | preparo | 0 | 0 |
| 2 | pp&m | -2025 | -5.2817 |
| 3 | L1 mes 4 | 22500 | 58.6854 |
| 4 | L2 investidor | 21375 | 55.7512 |
| 5 | L3 - | 0 | 0 |
| 6 | L4 - | 0 | 0 |
| 7 | corretagem | -1755 | -4.5775 |
| 8 | impostos | -1755 | -4.5775 |
| 9 | depois de impostos | 38340 | 100 |

### Página "detalhe" (quando estiver pronta)

| Linha | AI `cv_rotulos` | AJ `cv_totais` | AK `cv_perc` |
|---|---|---|---|
| 2 | pp&m geral | -2025 | -5.2817 |
| 3 | L1 parcela 1 | 6750 | 17.6056 |
| 4 | L1 parcela 2 | 15750 | 41.0798 |
| 6 | L1 receita | 22500 | 58.6854 |
| 8 | L1 corretagem | -900 | -2.3474 |
| 9 | L2 parcela 1 | 21375 | 55.7512 |
| 12 | L2 receita | 21375 | 55.7512 |
| 14 | L2 corretagem | -855 | -2.23 |
| 27 | receita total | 43875 | 114.4366 |
| 28 | fluxo das vendas | 40095 | 104.5775 |
| 29 | impostos | -1755 | -4.5775 |
| 33 | depois de impostos | 38340 | 100 |

### Conferência na Calculator

```
cv_preco_2
```

Esperado: 21375.

---

## T3b: Prova 2 de 2021, item 4b, sem corretagem (valores calculados, sem gabarito)

A partir do T3a, mude só:

| Tela | Campo | Digitar |
|---|---|---|
| Lote 2 | Corr. | `0` (os demais campos da corretagem do lote 2 apagam) |

Enter.

### Esperado no script

```
N = 18   RBV = 45000   R$ mil base
                                TOTAL         %
L1 mes 4                        22500    57.41%
L2 investidor                   21375    54.54%
Preparo                             0     0.00%
pp&m                            -2025    -5.17%
Corretagem                       -900    -2.30%
Fluxo das vendas                40950   104.48%
Impostos                        -1755    -4.48%
Depois de impostos              39195   100.00%
```

Conferência com a estrutura: depois de impostos no mês 18 = 35.640; TOTAL de impostos (1.755).

### Esperado na página "quadro"

| Linha | A `ci_meses` | B `cv_prep_col` | C `cv_ppm_tot` | D `cv_rlote_1` | E `cv_rlote_2` | F `cv_rlote_3` | G `cv_rlote_4` | H `cv_cor_tot` | I `cv_imp_col` | J `cv_rec_liq` |
|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 4 | 4 | 0 | -2025 | 6750 | 0 | 0 | 0 | -900 | -270 | 3555 |
| 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 7 | 7 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 8 | 8 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 9 | 9 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 10 | 10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 11 | 11 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 12 | 12 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 13 | 13 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 14 | 14 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 15 | 15 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 16 | 16 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 17 | 17 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 18 | 18 | 0 | 0 | 15750 | 21375 | 0 | 0 | 0 | -1485 | 35640 |

| Linha | K `cv_q_rotulos` | L `cv_q_totais` | M `cv_q_perc` |
|---|---|---|---|
| 1 | preparo | 0 | 0 |
| 2 | pp&m | -2025 | -5.1665 |
| 3 | L1 mes 4 | 22500 | 57.4053 |
| 4 | L2 investidor | 21375 | 54.535 |
| 5 | L3 - | 0 | 0 |
| 6 | L4 - | 0 | 0 |
| 7 | corretagem | -900 | -2.2962 |
| 8 | impostos | -1755 | -4.4776 |
| 9 | depois de impostos | 39195 | 100 |

### Página "detalhe" (quando estiver pronta)

| Linha | AI `cv_rotulos` | AJ `cv_totais` | AK `cv_perc` |
|---|---|---|---|
| 2 | pp&m geral | -2025 | -5.1665 |
| 3 | L1 parcela 1 | 6750 | 17.2216 |
| 4 | L1 parcela 2 | 15750 | 40.1837 |
| 6 | L1 receita | 22500 | 57.4053 |
| 8 | L1 corretagem | -900 | -2.2962 |
| 9 | L2 parcela 1 | 21375 | 54.535 |
| 12 | L2 receita | 21375 | 54.535 |
| 27 | receita total | 43875 | 111.9403 |
| 28 | fluxo das vendas | 40950 | 104.4776 |
| 29 | impostos | -1755 | -4.4776 |
| 33 | depois de impostos | 39195 | 100 |

---

## T4: Caso 4, ROL mês a mês (Resolução Completa, p. 56)

### Antes, no Bloco 2

Item fictício, só para ter N = 21 (o Caso 4 é o mesmo do T1 do Bloco 3).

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

### Digitar no Bloco 4

| Tela | Campo | Digitar |
|---|---|---|
| Geral | Modo | `2` (as telas passam a ser Geral e Resultado) |
| Geral | Forma | `1` |
| Geral | ROL | `294,497,278,504,515,486,267,465,278,375,436,395,261,373,433,331,258,0,0,22854,0` |

Enter.

### Esperado no script

```
N = 21   ROL = 29300   R$ mil base
                                TOTAL         %
Depois de impostos              29300   100.00%
```

### Esperado na página "quadro" (cresce de 18 para 21 linhas)

As colunas B a I ficam zeradas no modo 2; J é a ROL digitada; K mostra "L1 -" a "L4 -" nos lotes.

| Linha | A `ci_meses` | B `cv_prep_col` | C `cv_ppm_tot` | D `cv_rlote_1` | E `cv_rlote_2` | F `cv_rlote_3` | G `cv_rlote_4` | H `cv_cor_tot` | I `cv_imp_col` | J `cv_rec_liq` |
|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 294 |
| 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 497 |
| 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 278 |
| 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 504 |
| 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 515 |
| 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 486 |
| 7 | 7 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 267 |
| 8 | 8 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 465 |
| 9 | 9 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 278 |
| 10 | 10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 375 |
| 11 | 11 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 436 |
| 12 | 12 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 395 |
| 13 | 13 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 261 |
| 14 | 14 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 373 |
| 15 | 15 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 433 |
| 16 | 16 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 331 |
| 17 | 17 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 258 |
| 18 | 18 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 19 | 19 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 20 | 20 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 22854 |
| 21 | 21 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

| Linha | K `cv_q_rotulos` | L `cv_q_totais` | M `cv_q_perc` |
|---|---|---|---|
| 1 | preparo | 0 | 0 |
| 2 | pp&m | 0 | 0 |
| 3 | L1 - | 0 | 0 |
| 4 | L2 - | 0 | 0 |
| 5 | L3 - | 0 | 0 |
| 6 | L4 - | 0 | 0 |
| 7 | corretagem | 0 | 0 |
| 8 | impostos | 0 | 0 |
| 9 | depois de impostos | 29300 | 100 |

### Página "detalhe" (quando estiver pronta)

| Linha | AI `cv_rotulos` | AJ `cv_totais` | AK `cv_perc` |
|---|---|---|---|
| 33 | depois de impostos | 29300 | 100 |

---

## T5: Caso 4, ROL em total e parcelas (Lista Completa, p. 15)

Mesmo Bloco 2 do T4.

### Digitar no Bloco 4

| Tela | Campo | Digitar |
|---|---|---|
| Geral | Modo | `2` |
| Geral | Forma | `2` (aparece a tela "ROL - parcelas") |
| Geral | Total | `29300` |
| Geral | Parc. | `2` |
| ROL - parcelas | P1 % | `0.22` |
| ROL - parcelas | P1 Modo | `3` |
| ROL - parcelas | P1 Arred. | `1,1,1` (ignorado no modo 3) |
| ROL - parcelas | P1 Meses | `1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17` |
| ROL - parcelas | P1 Valores | `294,497,278,504,515,486,267,465,278,375,436,395,261,373,433,331,258` |
| ROL - parcelas | P2 % | `0.78` |
| ROL - parcelas | P2 Modo | `1` |
| ROL - parcelas | P2 Arred. | `1,1,1` |
| ROL - parcelas | P2 Meses | `20` |

Enter.

### Esperado no script

```
N = 21   ROL = 29300   R$ mil base
                                TOTAL         %
ROL parcela 1                    6446    22.00%
ROL parcela 2                   22854    78.00%
Depois de impostos              29300   100.00%
```

Conferência com a estrutura: parcela 1 = 6.446 (a soma dos valores confere com 22% × 29.300); parcela 2 = 22.854 no mês 20; `cv_rec_liq` igual ao T4.

### Esperado na página "quadro"

Igual ao T4.

| Linha | A `ci_meses` | B `cv_prep_col` | C `cv_ppm_tot` | D `cv_rlote_1` | E `cv_rlote_2` | F `cv_rlote_3` | G `cv_rlote_4` | H `cv_cor_tot` | I `cv_imp_col` | J `cv_rec_liq` |
|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 294 |
| 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 497 |
| 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 278 |
| 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 504 |
| 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 515 |
| 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 486 |
| 7 | 7 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 267 |
| 8 | 8 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 465 |
| 9 | 9 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 278 |
| 10 | 10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 375 |
| 11 | 11 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 436 |
| 12 | 12 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 395 |
| 13 | 13 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 261 |
| 14 | 14 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 373 |
| 15 | 15 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 433 |
| 16 | 16 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 331 |
| 17 | 17 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 258 |
| 18 | 18 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 19 | 19 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 20 | 20 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 22854 |
| 21 | 21 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

| Linha | K `cv_q_rotulos` | L `cv_q_totais` | M `cv_q_perc` |
|---|---|---|---|
| 1 | preparo | 0 | 0 |
| 2 | pp&m | 0 | 0 |
| 3 | L1 - | 0 | 0 |
| 4 | L2 - | 0 | 0 |
| 5 | L3 - | 0 | 0 |
| 6 | L4 - | 0 | 0 |
| 7 | corretagem | 0 | 0 |
| 8 | impostos | 0 | 0 |
| 9 | depois de impostos | 29300 | 100 |

### Página "detalhe" (quando estiver pronta)

| Linha | AI `cv_rotulos` | AJ `cv_totais` | AK `cv_perc` |
|---|---|---|---|
| 30 | ROL parcela 1 | 6446 | 22 |
| 31 | ROL parcela 2 | 22854 | 78 |
| 33 | depois de impostos | 29300 | 100 |

### Conferência na Calculator

```
cv_rol_col_1
```

Esperado: os 17 valores digitados nos meses 1 a 17 e 0 nos meses 18 a 21.

---

## No aparelho

Os mesmos casos, depois de transferir `pcc3412.tns` para a pasta MyLib da calculadora e `bloco_04.tns` para qualquer pasta, e de atualizar as bibliotecas (no manual: ctrl e depois menu, Student Software Guidebook, p. 439; no aparelho, ainda não usado).

Hipóteses que só o aparelho confirma:

- tab, as setas e enter chegam ao script (Lua API, 8.42, 8.3 e 8.20);
- as teclas de vírgula, ponto, espaço (no nome `mes 4`) e ÷ (como `/`, nas frações do Bloco 2) chegam pelo `on.charIn`;
- a tecla del apaga o último caractere (`on.backspaceKey`, Lua API, 8.8), inclusive para esvaziar Preco tot. no T2;
- o script do Bloco 4 lê as variáveis gravadas pelo do Bloco 2 no mesmo problema;
- o tempo do Enter no Bloco 4 (até 22 chamadas ao `ci_dist`, uma ao `cv_imp` e cerca de 190 gravações) é aceitável;
- o layout das telas com quatro campos por linha (pp&m e corretagem) e da tela Resultado com 10 linhas cabe na tela, sem corte;
- nomes com três `_` (`cv_rec_1_2`) no `var.store` e na planilha.

---

## Resultados

| Caso | Student Software | Aparelho | Observação |
|---|---|---|---|
| T1 script | | | |
| T1 quadro | | | |
| T1 Calculator (`cv_rec_1_2`) | | | |
| Variante do T1 (forma 3, igual ao T1) | | | |
| Variante Calculator (`cv_preco_1`, `cv_rbv`) | | | |
| T2 validação (Impostos `4`) | | | |
| T2 script | | | |
| T2 quadro (encolhe de 19 para 18 linhas) | | | |
| T2 Calculator (`cv_rbv`, `cv_ppmg_col`) | | | |
| T3a script | | | |
| T3a quadro | | | |
| T3a Calculator (`cv_preco_2`) | | | |
| T3b script | | | |
| T3b quadro | | | |
| T4 script | | | |
| T4 quadro (cresce de 18 para 21 linhas) | | | |
| T5 script | | | |
| T5 quadro | | | |
| T5 Calculator (`cv_rol_col_1`) | | | |
| Página "detalhe" (T1 a T5) | | | |
