# Bateria de testes: Bloco 1, parâmetros de atratividade

Arquivos: `01_bloco_parametros_atratividade.tib` (biblioteca `pcc3412`: `pa_arred`, `pa_calcref`, `pa_calctat`) e `01_bloco_parametros_atratividade.lua` (script).

Casos: T1, T2, T3a, T3b, T4, T5 e T6 da estrutura do bloco (`01_claude_code/00_estrutura_blocos/01_bloco_parametros_atratividade.md`). Todas as taxas em % ao ano:

- `ef bruta`, `ef liq`, tat efetiva (`ef`) e tat arredondada (`arred`): moeda da base, sem inflação;
- `nom bruta`, `nom liq` e tat nominal (`nom`): nominal, com a inflação arbitrada adiante;
- `liq` e as tat: depois de impostos; `eq bruta` = tat arredondada / (1 − p).

T1 e T2 não têm tat na estrutura. Neles vai uma tat neutra (m 1, base 1, p 0), escolhida pelo usuário: com ela, a tat nominal tem de ser igual a `nom liq`, e a tat efetiva igual a `ef liq`. Os valores arredondados dessa tat não estão na estrutura; saem das fórmulas dela.

Rode na ordem T1, T2, T3a, T3b, T4, T5, T6. A ordem também testa:

- os padrões dos campos vazios (T1, com todos os campos ainda vazios);
- a troca de origem: Mult. ref. e Infl. ref. somem (T1 → T2, T4 → T5) e voltam (T3b → T4, T5 → T6);
- a mudança de tamanho das listas: 1 → 3 tat (T2 → T3a), 3 → 2 (T3b → T4), 2 → 1 (T4 → T5);
- a tecla de apagar do Mac, ao voltar um campo ao padrão (IR no T5, Infl. ref. no T6);
- que o Infl. ref. escondido na origem 2 é ignorado (T5).

## Antes de começar

- Biblioteca `pcc3412.tns` em MyLib com `pa_arred`, `pa_calcref` e `pa_calctat`, e Refresh Libraries feito.
- Documento `bloco_01.tns` com o script e a planilha no problema 1, colunas ligadas pela célula de fórmula (Var > Link To):

| Coluna | Lista | Linhas |
|---|---|---|
| A | `pa_rot_ref` | 4: ef bruta, nom bruta, nom liq, ef liq |
| B | `pa_ref` | 4 |
| C | `pa_rot_tat` | 1 a 3: tat 1, tat 2, tat 3 |
| D | `pa_tat_nom` | 1 a 3 |
| E | `pa_tat_ef` | 1 a 3 |
| F | `pa_tat_arr` | 1 a 3 |
| G | `pa_eq_bruta` | 1 a 3 |

- Script corrigido nesta etapa (exibição com duas casas, empate para cima): cole o `.lua` de novo no Script Editor, Set Script e salve. Comece o T1 logo depois do Set Script, com todos os campos vazios.

Como digitar no script:

- Tab ou seta para baixo: próximo campo (no último, passa à tela seguinte). Shift+Tab ou seta para cima: campo anterior. Setas para os lados: troca de tela. Enter: calcula, de qualquer tela.
- Os campos guardam o que foi digitado no teste anterior. Ao entrar num campo, o primeiro caractere digitado substitui o conteúdo inteiro: digite o valor da tabela mesmo que o campo já pareça certo.
- Decimal com ponto.
- Nas tabelas, **vazio** quer dizer: deixe o campo sem nada, e ele mostra o padrão entre parênteses. Se o campo tiver conteúdo, apague com a tecla de apagar (⌫) até esvaziar. Se a tecla não apagar, anote e digite o valor indicado entre colchetes, que dá o mesmo resultado.
- Na tela 2, só as linhas tat até a Qtd recebem dados; as outras ficam apagadas e a Tab as pula.
- Na tela Resultado, as colunas da linha "Referencia" são ef bruta, nom bruta, nom liq, ef liq; as das linhas tat são nom, ef, arred, eq bruta. Abaixo, a legenda.
- Em todos os casos o arredondamento é o padrão (para cima, em 0,1 ponto percentual).
- Na planilha, o número de casas depende do formato de exibição do documento, e um inteiro pode aparecer como `6.`.

---

## T1: Caso 6, CDI (Resolução Completa, p. 112)

### Digitar

Tela 1:

| Campo | Digitar |
|---|---|
| Origem | `1` |
| Taxa ref. | `12.5` |
| Mult. ref. | vazio (1) |
| Inflacao | `4.5` |
| Infl. ref. | vazio (= adiante) |
| IR | vazio (15) |

Tela 2:

| Campo | Digitar |
|---|---|
| Qtd tat | `1` |
| tat 1 | Mult `1`, Base `1`, p vazio (0) |
| Arred. | vazio (1,0.1) |

Enter.

### Esperado no script

Faixa verde "Calculado. Listas pa_* gravadas." e tela Resultado:

```
Referencia    7.66    12.50    10.63    5.86
tat 1        10.63     5.86     5.90    5.90
```

`10.63` (e não `10.62`) confere a correção da exibição: o valor é 10,625 exato.

### Esperado na planilha

| Linha | A | B `pa_ref` |
|---|---|---|
| 1 | ef bruta | 7.6555 |
| 2 | nom bruta | 12.5 |
| 3 | nom liq | 10.625 |
| 4 | ef liq | 5.86124 |

| Linha | C | D `pa_tat_nom` | E `pa_tat_ef` | F `pa_tat_arr` | G `pa_eq_bruta` |
|---|---|---|---|---|---|
| 1 | tat 1 | 10.625 | 5.86124 | 5.9 | 5.9 |

Oficial: 10,63 e 5,86 (p. 112).

### Conferência na Calculator (mesmo problema)

| Digitar | Esperado |
|---|---|
| `pa_mult_ref` | `1` |
| `pa_ipca_ref` | `4.5` |
| `pa_ir` | `15` |
| `pa_desp` | `{0}` |
| `pa_arr` | `{1,0.1}` |

---

## T2: Caso 6, Tesouro IPCA (Resolução Completa, p. 112)

### Digitar

Tela 1 (com a origem 2, Mult. ref. e Infl. ref. somem):

| Campo | Digitar |
|---|---|
| Origem | `2` |
| Taxa ref. | `8` |
| Inflacao | `4` |
| IR | vazio (15) |

Tela 2:

| Campo | Digitar |
|---|---|
| Qtd tat | `1` |
| tat 1 | Mult `1`, Base `1`, p vazio (0) |
| Arred. | vazio (1,0.1) |

Enter.

### Esperado no script

```
Referencia    8.00    12.32    10.47    6.22
tat 1        10.47     6.22     6.30    6.30
```

### Esperado na planilha

| Linha | A | B `pa_ref` |
|---|---|---|
| 1 | ef bruta | 8 |
| 2 | nom bruta | 12.32 |
| 3 | nom liq | 10.472 |
| 4 | ef liq | 6.22308 |

| Linha | C | D | E | F | G |
|---|---|---|---|---|---|
| 1 | tat 1 | 10.472 | 6.22308 | 6.3 | 6.3 |

Oficial: 10,47 e 6,22 (p. 112).

---

## T3a: Caso 7, resolução (Resolução Completa, p. 123)

### Digitar

Tela 1:

| Campo | Digitar |
|---|---|
| Origem | `2` |
| Taxa ref. | `6` |
| Inflacao | `4` |
| IR | vazio (15) |

Tela 2:

| Campo | Mult | Base | p |
|---|---|---|---|
| Qtd tat | `3` | | |
| tat 1 (tatS) | `1.45` | `2` | `17.2` |
| tat 2 (tatAI) | `1.7` | `2` | `17.2` |
| tat 3 (tatE) | `3.5` | `2` | `14.73` |
| Arred. | vazio (1,0.1) | | |

Enter.

### Esperado no script

```
Referencia    6.00    10.24     8.70    4.52
tat 1        10.82     6.56     6.60    8.00
tat 2        12.00     7.69     7.70    9.30
tat 3        20.46    15.83    15.90   18.70
```

### Esperado na planilha (colunas C a G passam de 1 para 3 linhas)

| Linha | A | B `pa_ref` |
|---|---|---|
| 1 | ef bruta | 6 |
| 2 | nom bruta | 10.24 |
| 3 | nom liq | 8.704 |
| 4 | ef liq | 4.52308 |

| Linha | C | D | E | F | G |
|---|---|---|---|---|---|
| 1 | tat 1 | 10.8208 | 6.55846 | 6.6 | 8 |
| 2 | tat 2 | 11.9968 | 7.68923 | 7.7 | 9.3 |
| 3 | tat 3 | 20.464 | 15.8308 | 15.9 | 18.7 |

Oficial: 8,70; 4,52; 6,6 / 8,0; 7,7 / 9,3; 15,9 / 18,7 (p. 123). O 8,0 do tat 1 só fecha com a equivalência sobre a tat já arredondada (6,6 / 0,828 = 7,97).

---

## T3b: Caso 7, enunciado (tatE com p 0)

### Digitar

Só um campo muda em relação ao T3a. Tela 2, tat 3, p: `0`. Enter.

### Esperado no script

```
Referencia    6.00    10.24     8.70    4.52
tat 1        10.82     6.56     6.60    8.00
tat 2        12.00     7.69     7.70    9.30
tat 3        20.46    15.83    15.90   15.90
```

### Esperado na planilha

Igual ao T3a, menos G3 (`pa_eq_bruta`, linha 3): `15.9`.

Divergência entre enunciado e resolução no Caso 7: o enunciado traz 0,00% de impostos e de contas de comercialização para tatE (este teste); a resolução traz 6,73% e 8,00% (T3a).

---

## T4: Caso 5 (Resolução Completa, p. 78)

### Digitar

Tela 1 (com a origem 1, Mult. ref. e Infl. ref. voltam):

| Campo | Digitar |
|---|---|
| Origem | `1` |
| Taxa ref. | `12` |
| Mult. ref. | vazio (1) |
| Inflacao | `4` |
| Infl. ref. | `5.5` |
| IR | `0` |

Tela 2:

| Campo | Mult | Base | p |
|---|---|---|---|
| Qtd tat | `2` | | |
| tat 1 | `1.65` | `1` | `0` |
| tat 2 | `2` | `1` | `0` |
| Arred. | vazio (1,0.1) | | |

Enter.

### Esperado no script

```
Referencia    6.16    10.41    10.41    6.16
tat 1        17.17    12.67    12.70   12.70
tat 2        20.82    16.17    16.20   16.20
```

### Esperado na planilha (C a G passam de 3 para 2 linhas)

| Linha | A | B `pa_ref` |
|---|---|---|
| 1 | ef bruta | 6.16114 |
| 2 | nom bruta | 10.4076 |
| 3 | nom liq | 10.4076 |
| 4 | ef liq | 6.16114 |

| Linha | C | D | E | F | G |
|---|---|---|---|---|---|
| 1 | tat 1 | 17.1725 | 12.6659 | 12.7 | 12.7 |
| 2 | tat 2 | 20.8152 | 16.1684 | 16.2 | 16.2 |

Oficial: 6,16; 17,17; 12,70; 20,82; 16,20 (p. 78). Com IR 0, `nom liq` = `nom bruta`.

Falha de atualização: se a planilha continuar com a linha 3 em C a G, anote se ela some depois de clicar numa célula da coluna.

---

## T5: Prova Substitutiva de 2021 (quadro 1)

### Digitar

Tela 1 (origem 2: Mult. ref. e Infl. ref. somem; o Infl. ref. guarda o 5.5 do T4, que deve ser ignorado):

| Campo | Digitar |
|---|---|
| Origem | `2` |
| Taxa ref. | `6` |
| Inflacao | `4.2` |
| IR | vazio [15]: apague o `0` do T4 |

Tela 2:

| Campo | Mult | Base | p |
|---|---|---|---|
| Qtd tat | `1` | | |
| tat 1 | `2.5` | `1` | `0` |
| Arred. | vazio (1,0.1) | | |

Enter.

### Esperado no script

```
Referencia    6.00    10.45     8.88    4.50
tat 1        22.21    17.28    17.30   17.30
```

### Esperado na planilha (C a G passam de 2 para 1 linha)

| Linha | A | B `pa_ref` |
|---|---|---|
| 1 | ef bruta | 6 |
| 2 | nom bruta | 10.452 |
| 3 | nom liq | 8.8842 |
| 4 | ef liq | 4.49539 |

| Linha | C | D | E | F | G |
|---|---|---|---|---|---|
| 1 | tat 1 | 22.2105 | 17.2845 | 17.3 | 17.3 |

Valores calculados pelas fórmulas da estrutura (não estão na resolução).

### Conferência na Calculator

| Digitar | Esperado |
|---|---|
| `pa_ir` | `15` (o campo vazio voltou ao padrão) |
| `pa_ipca_ref` | `4.2` (e não 5.5: o campo escondido foi ignorado) |
| `pa_mult_ref` | `1` |

---

## T6: prova nova, Selic 2027 (quadro 1)

### Digitar

Tela 1 (origem 1: os campos voltam; o Infl. ref. ainda mostra o `5.5` do T4):

| Campo | Digitar |
|---|---|
| Origem | `1` |
| Taxa ref. | `12` |
| Mult. ref. | vazio (1) |
| Inflacao | `5` |
| Infl. ref. | vazio [5]: apague o `5.5` |
| IR | vazio (15) |

Tela 2:

| Campo | Mult | Base | p |
|---|---|---|---|
| Qtd tat | `1` | | |
| tat 1 | `2` | `1` | `0` |
| Arred. | vazio (1,0.1) | | |

Enter.

### Esperado no script

```
Referencia    6.67    12.00    10.20    4.95
tat 1        20.40    14.67    14.70   14.70
```

Se o Infl. ref. tivesse ficado com 5.5, a referência sairia outra (ef bruta 6,16): confira o 6.67.

### Esperado na planilha

| Linha | A | B `pa_ref` |
|---|---|---|
| 1 | ef bruta | 6.66667 |
| 2 | nom bruta | 12 |
| 3 | nom liq | 10.2 |
| 4 | ef liq | 4.95238 |

| Linha | C | D | E | F | G |
|---|---|---|---|---|---|
| 1 | tat 1 | 20.4 | 14.6667 | 14.7 | 14.7 |

Valores calculados pelas fórmulas da estrutura (não estão na resolução).

---

## No aparelho

Os mesmos casos, depois de transferir `pcc3412.tns` para a pasta MyLib da calculadora e o `bloco_01.tns` para qualquer pasta, e de atualizar as bibliotecas (no manual: ctrl e depois menu > Refresh Libraries, Student Software Guidebook, p. 439; no aparelho, ainda não usado).

Hipóteses que só o aparelho confirma:

- tab, as setas e enter chegam ao script (Lua API, 8.42, 8.3 e 8.20);
- as teclas de ponto e de vírgula chegam pelo `on.charIn` (a vírgula só no Arred., se for digitado);
- a tecla del apaga o último caractere (`on.backspaceKey`, Lua API, 8.8), necessária no T5 e no T6;
- o layout cabe na tela, sem corte: a grade da tela 2 e as quatro colunas da tela Resultado;
- a exibição com duas casas mostra `10.63` no T1.

---

## Resultados

| Caso | Student Software | Aparelho | Observação |
|---|---|---|---|
| T1 script (10.63) | | | |
| T1 planilha | | | |
| T1 Calculator (padrões) | | | |
| T2 script | | | |
| T2 planilha | | | |
| T3a script | | | |
| T3a planilha (1 → 3 linhas) | | | |
| T3b script | | | |
| T3b planilha (G3 = 15.9) | | | |
| T4 script | | | |
| T4 planilha (3 → 2 linhas) | | | |
| T5 script | | | |
| T5 planilha (2 → 1 linha) | | | |
| T5 tecla de apagar (IR) | | | |
| T5 Calculator (`pa_ipca_ref` = 4.2) | | | |
| T6 script | | | |
| T6 tecla de apagar (Infl. ref.) | | | |
| T6 planilha | | | |
