# Bloco 1: Parametros de atratividade

## Objetivo

Calcular a taxa para investimento isento de risco e as taxas de atratividade
(tat) a partir de uma taxa de referencia de mercado, de uma inflacao arbitrada
adiante e de multiplos evidenciados no mercado.

Todas as taxas sao equivalentes anuais, informadas e devolvidas em % ao ano
(exemplo: 12 significa 12% a.a.).

Fontes:

- Slides 110/111: (1 + tef) = (1 + tnom) / (1 + i).
- Resolucao Completa p.78 (Caso 5), p.112 (Caso 6) e p.123 (Caso 7).
- Prova Substitutiva 2021, quadro 1.
- Quadro 1 da prova nova (Selic 2027).

## Etapa A - Taxa de referencia

### Origem da taxa

| `pa_origem` | Tipo de taxa informada | Inclui inflacao? | Exemplos |
|---|---|---|---|
| 1 | nominal bruta | sim | CDI, Selic, TRJ |
| 2 | efetiva bruta | nao | Tesouro IPCA (NTN-B) |

### Calculo (valores em decimal; entradas e saidas em %)

Na origem 1:

- `ef_bruta = (1 + taxa * m0) / (1 + i0) - 1`. Aqui, i0 e a inflacao embutida
  na taxa informada.
- `nom_bruta = (1 + ef_bruta) * (1 + i) - 1`. Aqui, i e a inflacao arbitrada
  adiante.
- Quando i0 = i, `nom_bruta = taxa * m0`.

Na origem 2:

- `ef_bruta = taxa`.
- `nom_bruta = (1 + ef_bruta) * (1 + i) - 1`.
- m0 e i0 nao sao usados.

Nas duas origens:

- `nom_liq = nom_bruta * (1 - IR)`.
- `ef_liq = (1 + nom_liq) / (1 + i) - 1`.

| Taxa | Moeda | Inclui inflacao? |
|---|---|---|
| `ef_bruta` | moeda da base | nao |
| `nom_bruta` | nominal | sim (inflacao adiante i) |
| `nom_liq` (depois de impostos) | nominal | sim |
| `ef_liq` (depois de impostos) | moeda da base | nao |

A referencia nao e arredondada.

## Etapa B - Taxas de atratividade (ate 3)

Para cada tat k, com multiplo m, base b e percentual p:

Quando b = 1 (base nominal; Caso 5, Sub 2021 e prova nova):

- `tat_nom = m * nom_liq`.
- `tat_ef = (1 + tat_nom) / (1 + i) - 1`.

Quando b = 2 (base efetiva; Caso 7):

- `tat_ef = m * ef_liq`.
- `tat_nom = (1 + tat_ef) * (1 + i) - 1`.

Depois, para as duas bases:

- `tat_arr = arred(tat_ef)`, com o metodo de `pa_arr`. Padrao: para cima, em
  0,1%.
- `eq_bruta = arred(tat_arr / (1 - p))`, com o mesmo metodo.

Sobre os arredondamentos:

- So a tat efetiva e a equivalencia bruta sao arredondadas. A tat nominal sai
  sem arredondamento, como em p.78 (17,17).
- A equivalencia usa a tat ja arredondada. So assim os valores oficiais de
  p.123 fecham: 6,6 / 0,828 = 7,97, que vira 8,0. Com 6,558 / 0,828 = 7,92, o
  resultado viraria 7,9.
- A formula da equivalencia bruta nao esta nos materiais. E uma reconstrucao
  que reproduz os tres valores oficiais do Caso 7.
- p e a soma, em %, das contas que saem da receita bruta. No Caso 7, para tatS
  e tatAI (via FII), p = 14,0 (contas operacionais e de gestao em FII) + 0,00
  (impostos em FII) + 3,20 (FRA) = 17,2. Para tatE, p = impostos + contas de
  comercializacao. Com p = 0, eq_bruta = tat_arr.
- Em ponto flutuante, aplicar `round(valor, 8)` antes do arredondamento para
  cima. Isso evita que 6,6 exato vire 6,7.

## Entradas

| Variavel | Tipo | Descricao | Padrao |
|---|---|---|---|
| `pa_origem` | numero | 1 = nominal bruta; 2 = efetiva bruta | - |
| `pa_taxa_ref` | numero (%) | taxa bruta informada | - |
| `pa_mult_ref` | numero | multiplo sobre a taxa nominal informada (Caso 6: CDI x 1,00). So na origem 1 | 1 |
| `pa_taxa_ipca` | numero (%) | inflacao arbitrada adiante (i) | - |
| `pa_ipca_ref` | numero (%) | inflacao embutida na taxa nominal informada (i0). So na origem 1 | igual a `pa_taxa_ipca` |
| `pa_ir` | numero (%) | aliquota do imposto | 15 |
| `pa_qtd_tat` | numero | quantidade de tat (1 a 3) | - |
| `pa_mult` | lista | multiplo de cada tat | - |
| `pa_base` | lista | base de cada multiplo: 1 nominal; 2 efetiva | - |
| `pa_desp` | lista (%) | p de cada tat | 0 |
| `pa_arr` | lista | {metodo, multiplo}. Metodo: 0 exato, 1 para cima, 2 para baixo, 3 mais proximo. Multiplo em pontos percentuais | {1, 0.1} |

## Saidas

| Variavel | Conteudo |
|---|---|
| `pa_ref` | {ef_bruta, nom_bruta, nom_liq, ef_liq} |
| `pa_tat_nom` | tat nominal, uma por tat |
| `pa_tat_ef` | tat efetiva, sem arredondar |
| `pa_tat_arr` | tat efetiva arredondada |
| `pa_eq_bruta` | equivalencia bruta |

## Funcoes da biblioteca `pcc3412`

`pa_calcref(taxa,orig,ipca,iref,ir,m0)` retorna `pa_ref`. Argumentos:

- `taxa`: `pa_taxa_ref`;
- `orig`: `pa_origem`;
- `ipca`: `pa_taxa_ipca`;
- `iref`: `pa_ipca_ref`;
- `ir`: `pa_ir`;
- `m0`: `pa_mult_ref`.

Todos sao obrigatorios na chamada. Os padroes sao preenchidos pelo Lua.

`pa_calctat(nl,el,ipca,m,base,met,mult,p)` retorna
{tat_nom, tat_ef, tat_arr, eq_bruta} para uma tat. Argumentos:

- `nl` e `el`: itens 3 e 4 de `pa_ref`;
- `ipca`: `pa_taxa_ipca`;
- `m`, `base` e `p`: os itens k de `pa_mult`, `pa_base` e `pa_desp`;
- `met` e `mult`: os itens de `pa_arr`.

O Lua chama `pa_calctat` uma vez por tat e monta as listas de saida.

## Perguntas da tela Lua (nesta ordem)

1. Origem da taxa (1 ou 2).
2. Taxa bruta informada (%).
3. Somente na origem 1: multiplo sobre a taxa (Enter = 1).
4. Inflacao arbitrada adiante (%).
5. Somente na origem 1: inflacao embutida na taxa informada (Enter = igual a
   adiante).
6. Aliquota do imposto (Enter = 15).
7. Quantidade de tat (1 a 3).
8. Para cada tat: multiplo, base (1 ou 2) e p (Enter = 0).
9. Arredondamento (Enter = {1, 0.1}).

## Testes

Valores esperados com duas casas. A coluna "oficial" marca o que aparece na
resolucao.

| Teste | Entradas | Esperado | Oficial |
|---|---|---|---|
| T1 Caso 6 CDI | origem 1; 12,5; m0 1; i 4,5; IR 15 | ref {7,66; 12,50; 10,63; 5,86} | 10,63 e 5,86 (p.112) |
| T2 Caso 6 Tesouro | origem 2; 8,0; i 4,0; IR 15 | ref {8,00; 12,32; 10,47; 6,22} | 10,47 e 6,22 (p.112) |
| T3a Caso 7 | origem 2; 6,0; i 4,0; IR 15; tatS m 1,45, base 2, p 17,2; tatAI m 1,70, base 2, p 17,2; tatE m 3,50, base 2, p 14,73 | ref {6,00; 10,24; 8,70; 4,52}; tatS 10,82 / 6,56 / 6,6 / 8,0; tatAI 12,00 / 7,69 / 7,7 / 9,3; tatE 20,46 / 15,83 / 15,9 / 18,7 | 8,70; 4,52; 6,6; 8,0; 7,7; 9,3; 15,9; 18,7 (p.123) |
| T3b Caso 7, enunciado | igual a T3a, mas tatE com p 0 | tatE eq_bruta 15,9 | enunciado (quadro com 0,00%) |
| T4 Caso 5 | origem 1; 12; m0 1; i 4; i0 5,5; IR 0; m 1,65, base 1; m 2,00, base 1 | ref {6,16; 10,41; 10,41; 6,16}; 17,17 / 12,67 / 12,7; 20,82 / 16,17 / 16,2 | 6,16; 17,17; 12,70; 20,82; 16,20 (p.78) |
| T5 Sub 2021 | origem 2; 6,0; i 4,2; IR 15; m 2,5, base 1 | ref {6,00; 10,45; 8,88; 4,50}; tatE 22,21 / 17,29 / 17,3 | calculado |
| T6 Prova nova | origem 1; 12; m0 1; i 5; IR 15; m 2,0, base 1 | ref {6,67; 12,00; 10,20; 4,95}; tatE 20,40 / 14,67 / 14,7 | calculado |

## Observacoes

- Divergencia no Caso 7, linha "equivalencia bruta de tatE":
  - o enunciado traz impostos de 0,00% e contas de comercializacao de 0,00%;
  - a resolucao (p.123) traz 6,73% e 8,00%;
  - como p e uma entrada, o bloco atende as duas versoes (T3a e T3b).
- O quadro do Caso 7 cita "Tesouro IPCA 2032" na linha bruta e "2027" na linha
  depois de impostos. O calculo nao depende disso.
- Os nomes de variaveis tem no maximo dois `_`, o que ja foi confirmado no
  Student Software.