# Cartão de teste: pendências antes do Bloco 1

Arquivos: `00_teste_pendencias.tib` (função `tst_dobra_1`) e `00_teste_pendencias.lua` (script de teste).

O que se confirma:

| # | Pendência | Teste |
|---|---|---|
| 1a | `_` no meio do nome (dois `_`) na Calculator | T1a |
| 1b | `_` no meio do nome numa coluna de Lists & Spreadsheet | T1b |
| 1c | `_` no nome de função `LibPub`, chamada como `pcc3412\tst_dobra_1(...)` | T1c |
| 1d | `_` no nome com `var.store` e `var.recall` no Lua | T1d |
| 2 | lista gravada pelo Lua aparece na coluna ligada | T2 |
| 3 | a coluna se atualiza sozinha quando o Lua regrava a lista | T3 |
| 4 | o Lua chama `pcc3412\tst_dobra_1` por `math.eval` e mostra o resultado | T4 |

Regra de decisão: se T1a, T1b, T1c ou T1d falhar, em qualquer dos dois ambientes, os nomes dos blocos perdem o `_` (ex.: `ci_total_1` → `citotal1`).

Nas tabelas, "Fonte" é o manual que sustenta o passo. "Hipótese" é o que não está escrito nos manuais nem nas regras do projeto: o próprio passo confirma ou derruba.

---

## Parte A: Student Software no Mac

### A1. Biblioteca `pcc3412` (feito na etapa 1; pule se já existe em MyLib)

| Passo | O que fazer | Esperado | Fonte |
|---|---|---|---|
| 1 | File > New TI-Nspire Document - Handheld Page Size; escolher **Calculator** | página de Calculator no problema 1 | Student Software Guidebook, p. 45–46 |
| 2 | copiar a linha do `.tib` (⌘C), clicar na linha de entrada, colar (⌘V), tecla **return** | mensagem de definição concluída ("Done"), sem erro | Reference Guide, Define LibPub, p. 52; texto exato da mensagem: hipótese |
| 3 | File > Save Document, pasta `Documents/TI-Nspire/MyLib`, nome `pcc3412`, Save | `pcc3412.tns` em MyLib | Student Software Guidebook, p. 47 e 437–438 |
| 4 | Tools > Refresh Libraries | sem mensagem de erro | Student Software Guidebook, p. 439 |

### A2. Documento de teste (feito na etapa 2; pule se já existe)

| Passo | O que fazer | Esperado | Fonte |
|---|---|---|---|
| 1 | File > New TI-Nspire Document - Handheld Page Size; escolher **Calculator** | página 1 (Calculator) | Student Software Guidebook, p. 45–46 |
| 2 | Insert > Script Editor > Insert Script; título `Teste pendencias`; OK; colar o `.lua` inteiro (⌘A, ⌘C no arquivo; ⌘V no editor); **Set Script**; **Focus Script** | Console sem erro; tela com a barra "Teste de pendencias" e 6 linhas de instrução | Writing Lua Scripts Guide, p. 6 |
| 3 | Insert > Lists & Spreadsheet | página de planilha no mesmo problema | Student Software Guidebook, p. 259 |
| 4 | File > Save Document, fora da MyLib (ex.: `Documents/TI-Nspire`), nome `teste_pendencias` | `teste_pendencias.tns` salvo | Student Software Guidebook, p. 47; Set Script não salva (`.claude/rules/lua.md`) |

Conferência: as três páginas devem estar no problema 1. Se, no T2, a lista `tst_lista_1` não aparecer em Link To, a página do script ficou em outro problema.

### T1a. Calculator

Na página da Calculator do documento de teste:

| Passo | Digitar (return no fim) | Esperado | Falha se |
|---|---|---|---|
| 1 | `tst_total_1:=5` | `5` | erro de sintaxe, ou o resultado vem com unidade ou como número complexo |
| 2 | `tst_total_1+1` | `6` | qualquer coisa diferente de `6` |

Fonte: `_` é permitido no nome; no início indica unidade e no fim indica número complexo (Student Software Guidebook, Naming Variables, p. 120). Mais de um `_` no meio do nome: hipótese.

### T1b. Coluna da planilha ligada a uma lista com `_`

| Passo | Onde | O que fazer | Esperado |
|---|---|---|---|
| 1 | Calculator | digitar `tst_col_1:={1,2,3}`, return | `{1,2,3}` |
| 2 | planilha | clicar na **célula de fórmula** da coluna **B** (segunda de cima para baixo); botão **Var** da barra de ferramentas > **Link To** > `tst_col_1`; return | coluna B mostra 1, 2, 3 |

Fonte: Student Software Guidebook, Linking to an Existing List Variable, p. 261. Não digite o nome na célula do topo (nome da coluna): isso cria outra lista, e o nome já existente dá erro (p. 260).

### T1c. Função de biblioteca com `_`

| Passo | Onde | O que fazer | Esperado | Fonte |
|---|---|---|---|---|
| 1 | Calculator | digitar `pcc3412\tst_dobra_1(3)`, return | `6` | Student Software Guidebook, p. 438 (nome longo) |
| 2 | Documents Toolbox > aba **Utilities** > seção **Libraries** | procurar `pcc3412` | `pcc3412` com `tst_dobra_1` dentro | Student Software Guidebook, p. 93 (figura) e p. 438 |

Argumento de `tst_dobra_1(x)`: `x`, obrigatório, número ou lista; devolve `x*2`. Para lista, o resultado elemento a elemento é hipótese (não usado no teste).

Se der erro: código 1190 = documento de biblioteca não encontrado (conferir se está em MyLib e dar Refresh Libraries); código 1200 = objeto de biblioteca não encontrado (conferir `Define LibPub` no problema 1 e Refresh Libraries) (Reference Guide, Error Codes and Messages, p. 273).

### T1d, T2 e T4. Primeiro Enter no script

| Passo | O que fazer | Esperado na tela do script |
|---|---|---|
| 1 | ir à página do script, clicar nela e teclar **return** | linha "Enter numero 1" |
| 2 | ler a linha 1d de gravação | "1d store tst_total_2: ok" (verde) |
| 3 | ler a linha 1d de leitura | "1d recall tst_total_2 = 7 (esperado 7)" |
| 4 | ler a linha 2 de gravação | "2 store tst_lista_1: ok" (verde) |
| 5 | ler a linha 2 de leitura | "2 recall tst_lista_1 = {1, 10, 100}" |
| 6 | ler a linha 4 | "4 tst_dobra_1(1) = 2 (esperado 2)" |

Falhas possíveis:

- linha em vermelho com "ERRO": anote a mensagem ou o código. No `math.eval`, 1190 e 1200 têm o significado do T1c (Lua API, 12.1, p. 51; Reference Guide, p. 273);
- "ERRO Lua": erro do próprio script; tire uma captura de tela da tela e do Console do Script Editor;
- nada muda: o Enter não chegou ao script (clique na página do script e tente de novo).

Conferência cruzada na Calculator (as variáveis do Lua são as mesmas do problema):

| Digitar (return no fim) | Esperado |
|---|---|
| `tst_total_2` | `7` |
| `tst_lista_1` | `{1,10,100}` |

### T2. Lista do Lua na coluna da planilha

| Passo | O que fazer | Esperado |
|---|---|---|
| 1 | na planilha, célula de fórmula da coluna **A** > botão **Var** > **Link To** | `tst_lista_1` aparece na lista de variáveis (hipótese) |
| 2 | escolher `tst_lista_1`, return | coluna A mostra 1, 10, 100 |

Se a coluna A já estava ligada na etapa 2, ela já deve mostrar os valores do último Enter.

### T3. Atualização automática

| Passo | O que fazer | Esperado |
|---|---|---|
| 1 | voltar à página do script, clicar nela e teclar **return** | tela: "Enter numero 2" e "2 recall tst_lista_1 = {2, 20, 200}" |
| 2 | ir à planilha sem tocar em nada | coluna A mostra 2, 20, 200 |
| 3 | repetir 1 e 2 | Enter 3: coluna A mostra 3, 30, 300 |

Fonte: a coluna ligada "automatically shows any changes" feitas por outros aplicativos (Student Software Guidebook, p. 261). Que isso valha para gravações do Lua: hipótese. Falha se a coluna continuar com os valores antigos; nesse caso, anote também se ela muda depois de clicar numa célula da coluna.

---

## Parte B: aparelho (TI-Nspire CX II CAS)

### B1. Transferência

| Passo | O que fazer | Esperado | Fonte |
|---|---|---|---|
| 1 | ligar a calculadora ao Mac pelo cabo USB | calculadora aparece em Connected Handhelds | Handheld Guidebook, p. 79 |
| 2 | no Student Software, Documents Workspace > Content Explorer (Documents Toolbox) | painéis Computer e Connected Handhelds | Handheld Guidebook, p. 79–80 |
| 3 | no painel Computer, clicar em `pcc3412.tns`; File > Save to Handheld; dois cliques no nome da calculadora; abrir a pasta **MyLib**; salvar | `pcc3412.tns` na pasta MyLib da calculadora | Handheld Guidebook, p. 81; Student Software Guidebook, p. 437 |
| 4 | arrastar `teste_pendencias.tns` para a calculadora (qualquer pasta fora de MyLib) | arquivo na calculadora | Handheld Guidebook, p. 80 |
| 5 | desligar o cabo | | |

### B2. Atualizar bibliotecas e abrir o documento

| Passo | Teclas | Esperado | Fonte |
|---|---|---|---|
| 1 | ctrl e depois menu; escolher **Refresh Libraries** | sem erro | Student Software Guidebook, p. 439 (nota "Handheld"). Em que tela essa opção aparece não está no manual: hipótese. Se não aparecer, anote onde foi encontrada |
| 2 | tela inicial > **Browse** (ou tecla 2); navegar até `teste_pendencias`; enter | documento aberto | Handheld Guidebook, p. 33 |

Teclas usadas nos testes (Handheld Guidebook, Using Keyboard Shortcuts, p. 16–18; conferido no PDF, p. 16):

| Caractere | Teclas |
|---|---|
| `_` | ctrl e depois espaço |
| `\` | shift e depois ÷ |
| `→` (guardar) | ctrl e depois var |
| `{ }` | ctrl e depois ) |
| página seguinte / anterior | ctrl e depois ▶ / ctrl e depois ◀ |

### T1a no aparelho

Na página da Calculator (os valores já gravados no software são sobrescritos):

| Passo | Digitar (enter no fim) | Esperado |
|---|---|---|
| 1 | `8→tst_total_1` (`→` = ctrl e depois var) | `8` |
| 2 | `tst_total_1+1` | `9` |

O `→` substitui o `:=` porque a tecla está no manual (p. 16).

### T1b no aparelho

Use outra lista e outra coluna: não se liga a mesma variável duas vezes na mesma página (Student Software Guidebook, p. 261).

| Passo | Onde | O que fazer | Esperado |
|---|---|---|---|
| 1 | Calculator | `{4,5,6}→tst_col_2`, enter | `{4,5,6}` |
| 2 | planilha | ir à célula de fórmula da coluna **C** com as setas; tecla **var** > **Link To** > `tst_col_2`; enter | coluna C mostra 4, 5, 6 |

Fonte: "press [var] on the handheld, click Link To" (Student Software Guidebook, p. 261).

### T1c no aparelho

| Passo | O que fazer | Esperado |
|---|---|---|
| 1 | Calculator: `pcc3412\tst_dobra_1(3)` (`\` = shift e depois ÷), enter | `6` |
| 2 | tecla do Catálogo; percorrer as abas numeradas até a de objetos de biblioteca | `pcc3412` com `tst_dobra_1` |

O manual diz que as abas numeradas listam funções matemáticas, símbolos, modelos, objetos de biblioteca e unidades (Handheld Guidebook, Inserting Items from the Catalog, p. 22), mas não dá o número da aba de biblioteca. Anote o número.

### T1d, T2, T3 e T4 no aparelho

O contador do script volta a 0 ao abrir o documento, então o primeiro Enter grava de novo {1, 10, 100}. A coluna A pode estar mostrando os valores do último Enter no software (ex.: 3, 30, 300): a mudança para 1, 10, 100 já serve de teste de atualização.

| Passo | O que fazer | Esperado |
|---|---|---|
| 1 | ir à página do script (ctrl e depois ▶), tecla **enter** | as mesmas linhas do T1d/T2/T4 da Parte A, com "Enter numero 1"; que o enter do aparelho dispare `on.enterKey` está no manual (Lua API, 8.20, p. 39), mas é a primeira vez no aparelho |
| 2 | ir à planilha (ctrl e depois ▶) | coluna A: 1, 10, 100 |
| 3 | voltar ao script (ctrl e depois ◀), enter | "Enter numero 2"; "{2, 20, 200}"; "4 tst_dobra_1(2) = 4 (esperado 4)" |
| 4 | ir à planilha | coluna A: 2, 20, 200 |
| 5 | conferir o layout da tela do script | textos inteiros, sem corte embaixo nem à direita |
| 6 | Calculator: `tst_total_2`, enter | `7` |

Se o enter não mudar a tela, anote: pode ser que o script não esteja com o foco ou que a tecla dispare outro evento (`on.returnKey`, Lua API, 8.38, p. 43).

---

## Registro dos resultados

| Teste | Student Software | Aparelho | Observação (mensagem, código, captura) |
|---|---|---|---|
| T1a | | | |
| T1b | | | |
| T1c (chamada) | | | |
| T1c (Catálogo / Libraries) | | | nº da aba no aparelho: |
| T1d | | | |
| T2 | | | |
| T3 | | | |
| T4 | | | |
| Refresh Libraries no aparelho | — | | onde estava a opção: |
| enter do aparelho no script | — | | |
| layout da tela no aparelho | — | | |
