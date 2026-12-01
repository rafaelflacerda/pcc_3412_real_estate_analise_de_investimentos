# Bloco 5: Investimento x retorno, TIR e TRR

Monta, mês a mês, a parte final do quadro de receita líquida de vendas e investimento x retorno:
- movimento mensal;
- fluxo de caixa do empreendimento (posição acumulada);
- investimento;
- retorno;
- IP-retorno.

Também calcula a TIR, o IPronto e a TRR. Opcionalmente, monta o quadro com o investimento limitado a um valor ("limitando os investimentos a R$ mil X").

Todos os valores estão em R$ mil da moeda da base (pelo Ipca). Investimento tem sinal positivo e retorno tem sinal negativo, como na resolução do Caso 6 (p. 105 e 110). TIR, TC e TRR são taxas equivalentes anuais, efetivas, acima do Ipca, porque os fluxos estão em moeda da base.

Fontes:
- Slides 46 a 55 (PDF p. 47 a 56): fluxo de caixa no sistema empreendimento, investimento e retorno.
- Slides 118 a 127 (PDF p. 119 a 128): TIR, IPronto, TC e TRR.
- Slides 80 e 81 (PDF p. 81 e 82): parceria de investimento na SPE, com a Companhia investindo primeiro até um limite.
- Resolução Completa, Caso 6: p. 105 (investimento puro), p. 110 (com financiamento à produção), p. 112 (TC) e p. 113 (resumo).

## Divisão do trabalho

- Lua: leitura das variáveis dos Blocos 2, 3 e 4 (mesmo problema do documento), entradas, validações, gravação e tela Resultado.
- TI-Basic (biblioteca `pcc3412`): colunas e taxas.
- Lists & Spreadsheet: colunas ligadas às listas gravadas pelo Lua.

## Entradas

| # | Pergunta | Formato |
|---|---|---|
| 1 | Origem dos movimentos | 1 = com financiamento (`fp_total_base` + `cv_rec_liq`); 2 = investimento puro (`ci_soma` + `cv_rec_liq`); 3 = informar a lista de movimentos |
| 2 | Movimentos (só na origem 3) | lista de N valores, em R$ mil da base |
| 3 | TC: taxa conservadora, em % ao ano | taxa para investimento isento de risco, efetiva, depois de impostos (ex.: 4.95) |
| 4 | Limite de investimento (opcional) | vazio = sem quadro do limite; número > 0 = limite em R$ mil da base |
| 5 | Solução para os adicionais (só com limite) | vazio ou 0 = nenhuma; 1 = parceria na SPE; 2 = financiamento para capital de giro |
| 6 | Taxa da fonte adicional (só com solução) | % ao ano, efetiva, acima do Ipca (ex.: 20) |

Sobre a TC:
- Na prova, é a linha "efetiva, depois de impostos" da taxa para investimento isento de risco: o item 4 de `pa_ref` do Bloco 1.
- Digite a taxa com todas as casas que tiver. A resolução usa a taxa sem arredondar: no Caso 6, com o Tesouro, IPronto = 27.813 com 6,2231%, e 27.814 com 6,22%.

## Cálculo das colunas, mês a mês (k = 1 a N)

1. **Movimento mensal** (`iv_mov`).
   - Origem 1: `fp_total_base` + `cv_rec_liq`.
   - Origem 2: `ci_soma` + `cv_rec_liq`.
   - Origem 3: a lista informada.
   - Corresponde à linha "movimento financeiro mensal receita x custeio" do slide 46 e à coluna "movimento mensal" do Caso 6. No quadro da prova, é a coluna "movimentos financeiros mensais".
2. **Fluxo de caixa do empreendimento** (`iv_fluxo`): soma acumulada dos movimentos do mês 1 até k. Corresponde a "fluxo de caixa no sistema empreendimento, antes de investimento e retorno" no slide 46 e a "posições virtuais de caixa: fluxo de caixa" no Caso 6.
3. **Investimento** (`iv_inv`, positivo).
   - Seja Mk o menor valor do fluxo acumulado entre os meses 1 e k, com M0 = 0.
   - Investimento do mês k = M(k−1) − Mk. É o quanto a exposição máxima aumentou no mês; é zero quando o acumulado não desce abaixo do mínimo anterior.
   - Total do investimento = −(menor fluxo acumulado) = exposição máxima.
4. **Retorno** (`iv_ret`, negativo).
   - Seja Fk o menor valor do fluxo acumulado entre os meses k e N.
   - Seja Gk = máx(0, Fk − Mk) o retorno acumulado até k, com G0 = 0.
   - Retorno do mês k = −(Gk − G(k−1)).
   - Na prática: a sobra de caixa de um mês só vira retorno na parte que não será mais exigida adiante. O resto fica guardado e cobre os meses seguintes (slide 51: "retornos ocorrem quando aparecem recursos livres ... que não mais serão exigidos adiante").
   - Total do retorno = total do investimento + resultado, com o sinal trocado.
5. **Fluxo IR** (`iv_fluxo_ir`) = investimento + retorno: a coluna "fluxo IR para TIR" do Caso 6.
6. **Resultado** (`iv_resultado`) = fluxo acumulado do mês N = soma dos movimentos.

Exemplo do slide 46:
- movimentos −500, −100, 600, −700, 700, −300, 800, 400;
- acumulado −500, −600, 0, −700, 0, −300, 500, 900;
- investimento 500, 100, 0, 100, 0, 0, 0, 0 (total 700);
- retorno 0, 0, 0, 0, (400), 0, (800), (400) (total 1.600).

No mês 3, os 600 ficam guardados, porque o mês 4 exige 700. No mês 5, ficam 300 para o mês 6, e os 400 restantes voltam.

## Taxas

Taxa mensal equivalente: tm = (1 + taxa anual)^(1/12) − 1. Taxa anual: (1 + tm)^12 − 1.

1. **TIR** (`iv_tir`, % ao ano): a taxa mensal t que resolve Σ Ik/(1+t)^k = Σ Rk/(1+t)^k, com Ik o investimento e Rk o retorno em valor absoluto, depois anualizada.
2. **IPronto** (`iv_ipronto`, R$ mil da base, no mês 1): IPronto = Σ Ik/(1+TCm)^(k−1). É o valor que, aplicado à taxa conservadora, supre o fluxo de investimentos (slides 123 a 125). O expoente k − 1 coloca o IPronto no mês 1, como na coluna "fluxo para TRR na Companhia" do Caso 6. Foi conferido contra os valores oficiais da p. 113.
3. **TRR** (`iv_trr`, % ao ano): a taxa mensal t que resolve IPronto = Σ Rk/(1+t)^(k−1), depois anualizada (slides 125 e 126).
4. **IP-retorno** (`iv_ip_ret`): coluna do fluxo para a TRR. Mês 1: −IPronto + R1. Meses 2 a N: Rk, com sinal positivo.

Solução das equações: `nSolve` dentro de função da biblioteca, com variável local (já validado, `tibasic.md`), procurando t entre 0 e 1 ao mês. O `irr()` do Reference Guide (p. 99) pode servir de conferência na Calculator, mas o texto do manual não diz se o resultado sai em % ou em decimal (o exemplo é imagem): isso é hipótese até ser testado.

## Quadro do limite de investimento (opcional)

Só é calculado quando o limite L é informado.

| Coluna | Variável | Regra |
|---|---|---|
| investimento | `iv_inv` | do cálculo acima |
| retorno | `iv_ret` | do cálculo acima |
| investimento acumulado | `iv_inv_acum` | Ak = soma dos investimentos dos meses 1 a k |
| desembolso dentro do limite | `iv_desemb` | mín(Ik, máx(0, L − A(k−1))) |
| investimentos adicionais necessários | `iv_adic` | Ik − desembolso do mês |

A regra segue o exemplo do slide 81: a Companhia investe primeiro, até o limite, e o complemento vem de outra fonte (parceiro na SPE, slides 80 e 81, ou financiamento para capital de giro na Companhia, slides 82 e 83).

### Solução para os investimentos adicionais (colunas "<aux>")

**Interpretação nossa.** A prova deixa as duas colunas "<aux>" do quadro em branco e não diz para que servem. Aqui elas mostram o efeito da solução escolhida, como as colunas "retorno da SPE: parceiros / companhia" do slide 81 e "financiamento para capital de giro / retorno livre para a companhia" do slide 83.

As duas soluções estão nos slides como resposta para quando "a capacidade de investimento não for compatível com o montante e/ou o fluxo exigidos pelo empreendimento" (slide 82). A taxa da fonte adicional não vem no enunciado da prova: é arbitrada pelo aluno, e a resposta escrita deve dizer isso.

Sejam rm = (1 + taxa da fonte)^(1/12) − 1 e Rk o retorno do mês k em valor absoluto.

**Solução 1: parceria na SPE com renda-teto** (slides 80 e 81).
- O parceiro aporta os investimentos adicionais (`iv_adic`).
- Saldo do parceiro: Sk = S(k−1) × (1 + rm) + adicional do mês k, com S0 = 0.
- O parceiro recebe primeiro: pagamento do mês = mín(Rk, Sk), e o saldo cai nesse valor. Arredondamento do pagamento para cima, como no exemplo do slide (5.860,5 → 5.861); isto é hipótese.
- Retorno da empresa = Rk − pagamento ao parceiro.

**Solução 2: financiamento para capital de giro na Companhia** (slides 82 e 83).
- A empresa toma, de uma vez, o total dos investimentos adicionais, no primeiro mês em que há adicional (no slide 83: 5.348 no mês 3). O dinheiro fica parado até ser usado; é a ociosidade do slide 82.
- Saldo da dívida: Bk = B(k−1) × (1 + rm), a partir do mês da tomada.
- A dívida é paga primeiro com os retornos: pagamento do mês = mín(Rk, Bk), e o saldo cai nesse valor. Arredondamento para cima, como na solução 1.
- Retorno da empresa = Rk − pagamento da dívida.

Nas duas soluções:
- `iv_aux_fonte`: pagamento à fonte adicional (parceiro ou dívida), mês a mês;
- `iv_aux_emp`: retorno da empresa, mês a mês;
- TIR da fonte: aportes (solução 1) ou valor tomado (solução 2) contra os pagamentos;
- TIR da empresa: desembolso dentro do limite (`iv_desemb`) contra o retorno da empresa;
- se os retornos não bastarem para pagar a fonte, aparece um aviso.

Efeito, para a resposta escrita (exemplo dos slides 81 e 83):
- A TIR do empreendimento não muda: o fluxo do empreendimento é o mesmo.
- O resultado da empresa cai na parte paga à fonte acima do que ela aportou: 513 na parceria e 1.168 no financiamento.
- A taxa da empresa no exemplo:
  - na parceria, sobe para 29,7%, porque o parceiro recebe 20%, menos que a TIR do empreendimento (27,1%);
  - no financiamento, cai para 19,7%, por causa da ociosidade.
- Se a renda-teto fosse maior que a TIR do empreendimento, a taxa da empresa na parceria cairia.

Fica fora deste bloco: outras saídas citadas no slide 61 para falta de caixa no SGI (refazer o plano, injetar capital).

## Variáveis

Prefixo `iv_` (investimento x retorno). No máximo dois `_` por nome.

### Entradas

| Variável | Tipo | Conteúdo |
|---|---|---|
| `iv_origem` | número | 1, 2 ou 3 |
| `iv_mov_inf` | lista | movimentos informados (origem 3); `{}` nas origens 1 e 2 |
| `iv_taxa_tc` | número | TC em % ao ano |
| `iv_limite` | número | limite de investimento; 0 = sem quadro do limite |
| `iv_solucao` | número | 0 = nenhuma, 1 = parceria, 2 = financiamento para capital de giro |
| `iv_taxa_fonte` | número | taxa da fonte adicional, % ao ano |

### Saídas

| Variável | Tipo | Conteúdo |
|---|---|---|
| `iv_mov` | lista | movimento mensal |
| `iv_fluxo` | lista | fluxo de caixa acumulado |
| `iv_inv` | lista | investimento (positivo) |
| `iv_ret` | lista | retorno (negativo) |
| `iv_fluxo_ir` | lista | investimento + retorno |
| `iv_ip_ret` | lista | IP-retorno |
| `iv_inv_acum` | lista | investimento acumulado (quadro do limite) |
| `iv_desemb` | lista | desembolso dentro do limite |
| `iv_adic` | lista | investimentos adicionais necessários |
| `iv_aux_fonte` | lista | pagamento à fonte adicional (coluna "<aux>" 1) |
| `iv_aux_emp` | lista | retorno da empresa (coluna "<aux>" 2) |
| `iv_tir_fonte` | número | TIR da fonte adicional, % ao ano |
| `iv_tir_emp` | número | TIR da empresa, % ao ano |
| `iv_tot_inv` | número | total do investimento |
| `iv_tot_ret` | número | total do retorno (negativo) |
| `iv_resultado` | número | resultado |
| `iv_tir` | número | TIR, % ao ano |
| `iv_ipronto` | número | IPronto |
| `iv_trr` | número | TRR, % ao ano |

Sem quadro do limite: `iv_inv_acum`, `iv_desemb` e `iv_adic` = lista de N zeros. Sem solução: `iv_aux_fonte` e `iv_aux_emp` = lista de N zeros, e `iv_tir_fonte` e `iv_tir_emp` = 0.

### Funções da biblioteca `pcc3412`

Proposta; os nomes finais saem da etapa 1, conferidos no INDEX.md.

| Função | Retorno |
|---|---|
| `iv_col(mov,col)` | uma coluna, lista de N elementos: col = 1 fluxo acumulado, 2 investimento, 3 retorno |
| `iv_taxas(inv,ret,tc)` | lista {TIR % a.a., IPronto, TRR % a.a.} |

As colunas do quadro do limite e o IP-retorno são somas e mínimos simples: podem ser feitos no Lua, como `fp_total_base` no Bloco 3.

## Validações (no Lua)

Se alguma falhar, nada é calculado; a mensagem indica o campo e o problema.

1. Origens 1 e 2: `ci_qtd_periodos` existe. Origem 1: `fp_total_base` e `cv_rec_liq` existem, com N elementos. Origem 2: `ci_soma` e `cv_rec_liq` existem, com N elementos.
2. Origem 3: lista com pelo menos 2 valores. N = tamanho da lista.
3. Há investimento (algum fluxo acumulado < 0) e retorno (resultado + investimento > 0). Sem os dois, TIR e TRR não existem.
4. TC informada e > −100.
5. Limite vazio, 0 ou > 0.
6. Solução 0, 1 ou 2; 1 e 2 só com limite e com investimento adicional > 0.
7. Com solução 1 ou 2: taxa da fonte informada e > −100.

## Saída

Tela Resultado: totais de investimento, retorno e resultado; TIR, IPronto e TRR; com o limite, o total desembolsado e o total adicional. Legenda: "R$ mil da base; TIR, TC e TRR: efetivas, anuais, acima do Ipca".

Com solução, a tela mostra também o total pago à fonte, o retorno da empresa, a TIR da fonte e a TIR da empresa.

Planilha: mês | movimento mensal | fluxo de caixa | investimento | retorno | IP-retorno | investimento acumulado | desembolso | adicionais | aux: pagamento à fonte | aux: retorno da empresa.

## Casos de teste

### T1: exemplo do slide 46 (PDF p. 47), origem 3

Entradas: movimentos −500, −100, 600, −700, 700, −300, 800, 400; TC 0; sem limite.

| mês | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | total |
|---|---|---|---|---|---|---|---|---|---|
| fluxo acumulado | (500) | (600) | − | (700) | − | (300) | 500 | 900 | |
| investimento | 500 | 100 | − | 100 | − | − | − | − | 700 |
| retorno | − | − | − | − | (400) | − | (800) | (400) | (1.600) |

Resultado 900. Só as colunas são conferidas: o exemplo é mensal didático, e a TIR dele não tem sentido econômico.

### T2: Caso 6, investimento puro (Resolução Completa, p. 105 e 113)

Entradas: origem 3, com os movimentos da coluna "movimento mensal" da p. 105:
(10.000), (540), (750), (750), (750), (415), (205), (205), (977), (1.500), (1.500), (2.220), (2.220), (2.220), (1.506), (1.506), (1.506), 90, 34.640.

Variante: origem 2, com o Bloco 2 no T1 com N = 19 e o Bloco 4 no T1. Esperado: os mesmos valores.

Esperado:
- investimento: igual ao movimento negativo dos meses 1 a 17, total 28.770;
- retorno: (90) no mês 18 e (34.640) no mês 19, total (34.730);
- resultado: 5.960;
- TIR: 21,8% (21,76);
- TC 5,8612 (CDI, p. 112): IPronto 27.866, TRR 15,8% (15,81);
- TC 6,2231 (Tesouro, p. 112): IPronto 27.813, TRR 16,0% (15,96).

### T3: Caso 6, com financiamento à produção (Resolução Completa, p. 110 e 113)

Entradas: origem 3, com os movimentos da p. 110:
(10.000), (540), (750), (750), (750), (415), 365, 358, (422), (340), (355), (1.090), (545), (567), 125, (405), (420), 1.166, 20.619.

Variante: origem 1, com o Bloco 2 (T1, N = 19), o Bloco 3 (T2) e o Bloco 4 (T1). Esperado: os mesmos valores.

| mês | fluxo acumulado | investimento | retorno |
|---|---|---|---|
| 1 | (10.000) | 10.000 | − |
| 2 | (10.540) | 540 | − |
| 3 | (11.290) | 750 | − |
| 4 | (12.040) | 750 | − |
| 5 | (12.790) | 750 | − |
| 6 | (13.205) | 415 | − |
| 7 | (12.840) | − | − |
| 8 | (12.482) | − | − |
| 9 | (12.904) | − | − |
| 10 | (13.244) | 39 | − |
| 11 | (13.599) | 355 | − |
| 12 | (14.689) | 1.090 | − |
| 13 | (15.234) | 545 | − |
| 14 | (15.801) | 567 | − |
| 15 | (15.676) | − | − |
| 16 | (16.081) | 280 | − |
| 17 | (16.501) | 420 | − |
| 18 | (15.335) | − | (1.166) |
| 19 | 5.284 | − | (20.619) |

- Totais: investimento 16.501; retorno (21.785); resultado 5.284.
- TIR: 24,7% (24,66).
- TC 5,8612: IPronto 16.269, TRR 21,6% (21,56).
- TC 6,2231: IPronto 16.256, TRR 21,6% (21,62).

### T4: quadro do limite, exemplo do slide 81 (PDF p. 82)

Entradas: origem 3, com a coluna INV x RET do exemplo como movimentos: (2.093), (2.093), (2.094), 0, 0, 0, (177), (265), (280), (637), (662), (684), (538), (557), (568), 13.072. Limite 5.300. TC 0.

Esperado:
- investimento total: 10.648;
- desembolso dentro do limite: 2.093, 2.093 e 1.114 nos meses 1 a 3, total 5.300;
- adicionais: 980 no mês 3, depois 177, 265, 280, 637, 662, 684, 538, 557 e 568, total 5.348 (colunas "companhia" e "parceiros" do slide).
- TIR do empreendimento: 27,1% (calculada; o slide não mostra).

Variante T4a, solução 1 (parceria), taxa da fonte 20:
- pagamento ao parceiro: 5.861 no mês 16 (slide 81: "parceiros 5.861");
- retorno da empresa: 7.211 no mês 16 (slide 81: "companhia 7.211");
- TIR do parceiro: 20,0%; TIR da empresa: 29,7% (slide 81).

Variante T4b, solução 2 (financiamento para capital de giro), taxa da fonte 20:
- dívida tomada no mês 3: 5.348;
- pagamento da dívida: 6.516 no mês 16 (custo 1.168, slide 83);
- retorno da empresa: 6.556 no mês 16 (slide 83);
- TIR da empresa: 19,7% (slide 83).

### T5: Prova 2 de 2021, cenário do item 4a (informativo)

Entradas: origem 3, com os movimentos montados pelos Blocos 2 a 4 (quadro 2 com total (34.923)):
(9.000), (1.100), (1.100), 2.455, (880), (356), (363), (1.249), (734), (746), (1.637), (1.133), (1.150), (580), (939), (954), 1.088, 22.830.

TC 2,0.

Esperado pelo método deste bloco:
- investimento: 19.466;
- retorno: (23.918);
- resultado: 4.452;
- TIR: 22,3%;
- IPronto: 19.309;
- TRR: 16,4%.

O enunciado da prova informa TIR 22,6% e TRR 16,2%. A diferença não foi explicada: nenhuma variante testada reproduz esses valores. Este teste não aprova nem reprova o bloco; quem valida o método são o T2 e o T3, oficiais.

## Pendências

1. Divergência da Prova 2 de 2021 (T5): o método reproduz exatamente o Caso 6 oficial, mas não os 22,6% e 16,2% do enunciado de 2021.
2. Colunas "<aux>" do quadro do limite: a prova não as define. Aqui elas são usadas para as soluções dos slides 80 a 83, por interpretação nossa.
3. Soluções com mais de um mês de retorno: o exemplo dos slides tem retorno num mês só. Pagar primeiro a fonte e dar o resto à empresa é uma extensão nossa.
4. Arredondamento do pagamento à fonte para cima: deduzido do exemplo (5.860,5 → 5.861).
5. `irr()`: unidade do resultado (% ou decimal) a testar no Student Software, se for usado.
6. Nomes com `iv_` e dois `_` (`iv_fluxo_ir`, `iv_inv_acum`, `iv_ip_ret`, `iv_tot_inv`, `iv_tot_ret`, `iv_taxa_tc`, `iv_mov_inf`): dentro do que já foi validado.