# Registro do trabalho

## 2026-11-30 — Teste de pendências, etapa 1: função TI-Basic

Registro retroativo, feito em 2026-11-30 junto com a etapa 3.

Arquivos:
- criado `01_claude_code/02_scripts_lua/00_teste_pendencias.tib`.

Decisões:
- Uma só função, `Define LibPub tst_dobra_1(x)=x*2`, na forma de uma linha do `Define LibPub` (Reference Guide, p. 52). Sem `Func...EndFunc`, porque a conta é uma expressão.
- Nome com dois `_`, para reproduzir o caso de `ci_total_1`. Tem 11 caracteres; o limite de objeto de biblioteca é 15 (Student Software Guidebook, p. 438). Não consta no índice do Reference Guide.
- Prefixo `tst_` em todos os nomes de teste, para não ocupar nomes dos blocos.
- Biblioteca criada na Calculator, no problema 1 de `pcc3412.tns`, salva em MyLib, seguida de Tools > Refresh Libraries (Student Software Guidebook, p. 437–439).
- Correção dada ao usuário no chat: a lista de bibliotecas fica no Documents Toolbox > Utilities > seção Libraries, não numa aba do Catálogo (Student Software Guidebook, figura da p. 93).

Hipóteses ainda não testadas na etapa:
- Mais de um `_` no meio do nome. O manual permite `_` (p. 120), mas não trata de vários. Resolvida na etapa 3, no Student Software.
- Texto exato da mensagem após colar o `Define`. Resolvida na etapa 3: "Done".

Resultados informados pelo usuário:
- Student Software: biblioteca criada e funcionando ("deu certo").
- Aparelho: não testado.

Pendências:
- Teste no aparelho.

Commit: `666925b` — "Teste de pendencias: funcao TI-Basic".

## 2026-11-30 — Teste de pendências, etapa 2: script Lua

Registro retroativo, feito em 2026-11-30 junto com a etapa 3.

Arquivos:
- criado `01_claude_code/02_scripts_lua/00_teste_pendencias.lua`.

Decisões:
- `platform.apiLevel = '2.0'`: nível da Table A.1 (Lua API, p. 138). Nesse nível, o `math.eval` calcula em modo aproximado com precisão total (12.1, p. 51).
- Todo o teste fica em `on.enterKey`, porque o `math.eval` não está disponível na inicialização (12.1, p. 52). Ao abrir, a tela só mostra instruções.
- A cada Enter: grava e lê `tst_total_2 = 7` (pendência 1d); grava e lê `tst_lista_1 = {k, 10k, 100k}`, com k = número do Enter (pendências 2 e 3); chama `pcc3412\tst_dobra_1(k)` por `math.eval` e mostra o esperado 2k (pendência 4).
- Retornos de `var.store`, `var.recall` e `math.eval` tratados e mostrados na tela (Lua API, 18.4, 18.7 e 12.1).
- `pcall` em volta do teste, para mostrar erro do Lua na tela: no aparelho não há Console.
- Texto posicionado pela base com `texto()` e `fonte()`, recuos 13 (r 9) e 15 (b 10) das regras. Textos longos quebrados a cada 44 caracteres, para não cortar mensagens de erro.
- Sete cores do arquivo Dracula: fundo, selecao, texto, rotulo, ok, falha, barraTexto.
- Planilha ligada pela célula de fórmula, com Var > Link To, e não pela célula do nome da coluna, que criaria outra lista (Student Software Guidebook, p. 260–261).
- O primeiro Enter vem antes de ligar a coluna, porque a lista precisa existir para aparecer no Link To.
- Sintaxe não conferida antes de entregar: não há interpretador Lua no Mac. A primeira checagem foi o Set Script.

Hipóteses ainda não testadas na etapa (todas resolvidas na etapa 3, no Student Software):
- A coluna ligada se atualiza com gravações feitas pelo Lua. O manual só fala de "other TI-Nspire applications" (p. 261).
- Uma lista criada por `var.store` aparece em Link To.
- `var.store` continua funcionando depois que a lista está ligada a uma coluna.
- A página do script fica no mesmo problema das outras.

Resultados informados pelo usuário:
- Student Software: montagem do documento de teste deu certo (Set Script sem erro, primeiro Enter com as linhas 1d, 2 e 4, coluna A ligada a `tst_lista_1`).
- Aparelho: não testado.

Pendências:
- Teste no aparelho.

Commit: `2cd9195` — "Teste de pendencias: script Lua".

## 2026-11-30 — Teste de pendências, etapa 3: cartão de teste

Arquivos:
- criado `01_claude_code/02_scripts_lua/00_teste_pendencias_testes.md`;
- criado `01_claude_code/03_registro/registro.md` (este arquivo, com as entradas retroativas das etapas 1 e 2).

Decisões:
- Cartão em duas partes: A (Student Software no Mac) e B (aparelho), com tabela final para anotar os resultados.
- Teclas do aparelho conferidas no PDF do Handheld Guidebook, p. 16, porque a tabela em markdown estava achatada: `_` = ctrl e espaço; `\` = shift e ÷; `→` = ctrl e var; `{ }` = ctrl e `)`.
- No aparelho, atribuição com `→` em vez de `:=`, porque a tecla do `→` está no manual.
- No aparelho, T1b com `tst_col_2` na coluna C: não se liga a mesma variável duas vezes na mesma página (Student Software Guidebook, p. 261).
- Significado dos códigos 1190 e 1200 incluído no cartão (Reference Guide, p. 273).
- Conferência cruzada na Calculator (`tst_total_2` e `tst_lista_1`) para ver se Lua e Calculator usam as mesmas variáveis do problema.
- Teste do hook antes do commit: commit só com o cartão foi bloqueado com a mensagem "Commit bloqueado: acrescente a entrada desta etapa em 01_claude_code/03_registro/registro.md e inclua o arquivo no commit (git add)."

Resultados informados pelo usuário — Student Software: todos os testes da Parte A passaram.
- `_` no meio dos nomes, inclusive mais de um `_`, funciona na Calculator, na planilha, na biblioteca `pcc3412` e no Lua (`var.store` e `var.recall`). **Candidato a regra.**
- Lista gravada pelo Lua com `var.store` aparece na coluna da planilha ligada a ela. **Candidato a regra.**
- A planilha se atualiza sozinha quando o Lua regrava a lista. **Candidato a regra.**
- O Lua chama a função da biblioteca por `math.eval` e recebe o resultado. **Candidato a regra.**
- Na Calculator, `tst_total_2` deu 7 e `tst_lista_1` deu {1,10,100}, gravadas pelo Lua.
- Var > Link To da planilha mostrou `tst_lista_1`, criada pelo Lua.
- Documents Toolbox > Utilities > Libraries mostrou `pcc3412` com `tst_dobra_1`.
- Ao colar o `Define LibPub`, a Calculator mostrou "Done".

Resultados — aparelho: não testado.

Hipóteses ainda não testadas (aparelho):
- Onde fica a opção Refresh Libraries (manual: ctrl e menu, p. 439).
- Número da aba de biblioteca do Catálogo.
- O enter do aparelho dispara `on.enterKey` no script.
- O layout da tela do script cabe na tela do aparelho.
- Todos os resultados da Parte A repetidos no aparelho.

Pendências:
- Rodar a Parte B do cartão no aparelho.
- Pendência 3 do Bloco 1 (nome do item no cabeçalho da coluna) não entrou neste teste.

Commit: "Teste de pendencias: cartao de teste e registro" (hash no `git log`; o registro entra no próprio commit).

## 2026-12-01 — Bloco 1, etapa 1: funções TI-Basic

Arquivos:
- criado `01_claude_code/02_scripts_lua/01_bloco_contas_implantacao.tib` (`ci_arred` e `ci_dist`, nessa ordem de colagem).

Decisões:
- "Mais próximo" com `mult*floor(v/mult+1/2)`, sem `round()`: o verbete não diz como trata a metade e, sem `digits`, arredonda a 12 algarismos significativos, não ao inteiro (Reference Guide, p. 160). Como v é positivo antes da troca de sinal, a metade vai para cima (825,5 → 826).
- "Para cima" com `ceiling` e "para baixo" com `floor` (Reference Guide, p. 25 e 76). Método exato devolve v.
- `ci_arred` com um `If ... EndIf` e um `Return` por método, sem `ElseIf`, que não está nas regras de colagem.
- Mês do ajuste = `max(meses)` (Reference Guide, p. 116): vale para meses fora de ordem e não contínuos.
- Ajuste só se `aju=1`, método diferente de exato e modo diferente de 3, conforme a seção "Arredondamento" da estrutura.
- Lista montada com `newList(n)` e soma de `seq(when(cont=mes,valor,0),cont,1,n)` (p. 125, 164 e 205). Não usei `lista[i]:=valor` porque a atribuição a elemento não está nos manuais. A leitura `meses[indx]` está no exemplo `Ans[2]` de `zeros()` (p. 207).
- Contas exatas e `approx()` só no retorno: na Calculator, a CAS mantém frações (25/300·18000 = 1500 exato) até o `ceiling`; o retorno sai em decimais, como a planilha e o Lua recebem (Reference Guide, p. 17).
- Mantida `tst_dobra_1` na biblioteca até a Parte B do cartão de pendências no aparelho. Para apagar depois: `DelVar tst_dobra_1` no problema 1, salvar e Refresh Libraries (Reference Guide, p. 53; remover objeto `LibPub` com `DelVar` é dedução, a confirmar).
- Valores esperados de T1 a T4 conferidos antes da entrega com uma simulação do algoritmo em frações exatas (Python, fora do projeto).

Resultados informados pelo usuário — Student Software:
- Colagem das duas linhas na Calculator do problema 1 de `pcc3412`, salvar e Refresh Libraries: certo.
- T1 a T4, as dez chamadas de `pcc3412\ci_dist(...)`: todas iguais ao esperado.
- `pcc3412\ci_arred(825.5,3,1)` = 826.
- Meses fora de ordem `{6,1,5,2,4,3}` deram a mesma lista do terreno do T2.
- Percentuais em decimal (`approx({26/300,...})`, como chegam pelo Lua) com `ceiling`: −1560, sem resíduo.
- `For` em linha numa `Func` funciona. **Candidato a regra.**
- `seq()` com variável `Local` dentro de `Func`, e `when()` dentro de `seq()`, funcionam. **Candidato a regra.**
- `{}` (lista vazia) aceito como argumento de função de biblioteca. **Candidato a regra.**
- `-lista` (sinal negativo digitado como hífen) colado sem erro. **Candidato a regra.**

Resultados — aparelho: não testado.

Hipóteses ainda não testadas:
- Todas as chamadas acima no aparelho.
- `DelVar` remove um objeto `LibPub` da biblioteca.
- Pelo Lua (`math.eval` em modo aproximado), outros percentuais em decimal podem deixar resíduo antes do `ceiling`; só o caso 26/300 foi testado.

Pendências:
- Etapa 2 (script Lua) e etapa 3 (bateria de testes) do Bloco 1.
- Teste no aparelho.

Commit: "Bloco 1: funcoes TI-Basic" (hash no `git log`; o registro entra no próprio commit).

## 2026-12-01 — Bloco 1, etapa 2: script Lua

Arquivos:
- criado `01_claude_code/02_scripts_lua/01_bloco_contas_implantacao.lua`.

Decisões (as quatro primeiras escolhidas pelo usuário):
- Formulário por telas: Geral (N e itens), uma tela por item (Nome, Total, Modo, Meses, Param., Arred.) e Resultado. Tab e setas para cima e para baixo mudam de campo; setas para os lados mudam de tela; Enter calcula de qualquer tela.
- Listas digitadas numa linha, separadas por vírgula; cada elemento avaliado por `math.eval`, para aceitar frações (25/300). Sem intervalos (6-17), que a estrutura não pede.
- Pendência 4 do Bloco 1: as duas formas. Legenda na tela Resultado (item, TOTAL, %) e lista de textos `ci_nomes` (7 elementos: itens 1 a 6, "-" nos não usados, "Contas da implantacao") numa coluna da planilha.
- Planilha com colunas separadas: A `ci_meses`; B a G `ci_col_1` a `ci_col_6`; H `ci_soma`; I `ci_nomes`; J `ci_totais`; K `ci_perc`. Segue as variáveis da estrutura; TOTAL e % não ficam como linhas acima dos meses.
- Arredondamento num campo só, `metodo,multiplo,ajuste`, padrão `1,1,1`.
- Nome: itens 1 a 3 começam com os nomes padrão; digitar 1, 2 ou 3 troca pelo nome padrão ao sair do campo.
- Ao entrar num campo, o primeiro caractere digitado substitui o conteúdo, para não apagar nomes longos letra a letra.
- Validações da estrutura (1 a 5), mais modo (1, 2 ou 3) e arredondamento (método 0 a 3, múltiplo > 0, ajuste 0 ou 1), para não mandar ao `ci_dist` valor que ele não trata. Na primeira falha nada é gravado, e a tela vai ao item com a mensagem.
- Percentual digitado como fração de 1 (0.04 ou 4/100); soma = 1 com tolerância 1e-9. Valores por período: soma = total com tolerância 1e-9 e mensagem com a diferença.
- `ci_soma`, `ci_totais` e `ci_perc` calculados no Lua (somas simples); `ci_perc` em %, com 100 no último elemento.
- Gravação: saídas primeiro, depois entradas; gravações que falham são listadas na faixa da tela.
- Números montados para o `math.eval` com o "e" trocado por `string.uchar(0xF000)` (Lua API, 12.1, p. 51).
- `pcall` em todos os eventos, com o erro do Lua na faixa da tela. Sem `on.save`/`on.restore`: a estrutura não pede.
- Sintaxe não conferida antes da entrega: não há interpretador Lua no Mac.

Resultados informados pelo usuário — Student Software:
- Set Script sem erro; script, planilha e documento `bloco_01` montados conforme o passo a passo; "deu tudo certo, sem problemas".
- Caso testado nas capturas de tela: 2 itens; item 1 "Terreno, projeto e outros", total 19800, modo 3, meses 1 a 4, valores 14700, 1700, 1700, 1700; item 2 "Construcao", total 35000, modo 2, meses 5 a 16, arredondamento {1,1,1}.
- Layout na visualização Handheld: campos, linha de ajuda em fonte 7 e linha de teclas cabem na tela sem corte (capturas).
- Tab, setas e digitação nos campos funcionam; Caps Lock aparece na barra do software.
- `math.eval("pcc3412\\ci_dist(...)")` chamado pelo Lua devolve a lista ao script. **Candidato a regra.**
- Colunas ligadas às listas `ci_*` gravadas pelo Lua, inclusive `ci_nomes` (lista de textos), conforme o relato do usuário. **Candidato a regra.**

Resultados — aparelho: não testado.

Hipóteses ainda não testadas:
- `var.store` de lista vazia (`ci_param_i` no modo 1): o caso das capturas não tem item no modo 1.
- Planilha regravada com listas de outro tamanho (N diferente).
- Qual evento o ⌫ do Mac dispara nos campos.
- Tudo no aparelho, inclusive o layout e as teclas.

Pendências:
- Etapa 3 do Bloco 1 (bateria de testes), com T1 a T4 e o teste da validação 5.
- Teste no aparelho.

Commit: "Bloco 1: script Lua" (hash no `git log`; o registro entra no próprio commit).

## 2026-12-01 — Bloco 1, etapa 3: bateria de testes

Arquivos:
- criado `01_claude_code/02_scripts_lua/01_bloco_contas_implantacao_testes.md`.

Decisões:
- Um cartão por caso da estrutura (T1 a T4), com o teste da validação 5 dentro do T3, como na estrutura.
- Cada cartão manda digitar todos os campos, inclusive o Nome (`1`, `2` ou `3`), porque o script guarda o que foi digitado no caso anterior.
- Esperado no script (legenda com TOTAL e %) e na planilha, linha a linha, colunas A a K; colunas E, F e G (sempre 0) citadas uma vez só.
- Valores esperados gerados por simulação do algoritmo em frações exatas (Python, fora do projeto); conferem com os da estrutura. Os % de T3 e T4 não estão na estrutura: calculados pela regra dela (TOTAL do item / TOTAL das contas da implantação), e o cartão diz isso.
- Ordem T1, T2, T3, T4 escolhida para testar também três hipóteses da etapa 2: lista vazia em `ci_param_i` (T1, conferida na Calculator), N de 17 para 18 (T2) e de 3 para 2 itens (T3).
- Seção do aparelho só com as hipóteses que ele precisa confirmar, entre elas a tecla ÷ mandando `/` ao script (T1 e T2 usam `25/300`).

Resultados informados pelo usuário — Student Software: todos os casos deram certo.
- T1 a T4: script (faixa verde e legenda) e planilha iguais ao esperado.
- `var.store` aceita lista vazia (`ci_param_1 = {}` na Calculator). **Candidato a regra.**
- Coluna ligada se atualiza quando o Lua regrava a lista com outro tamanho (17 para 18 linhas). **Candidato a regra.**
- Coluna ligada a uma lista de textos gravada pelo Lua (`ci_nomes`) mostra os textos. **Candidato a regra.**
- Itens não usados: coluna zerada e "-" em `ci_nomes` (T3).
- Validação 5: faixa vermelha com a diferença 100, nada gravado; a planilha manteve os valores do T3.

Resultados — aparelho: não testado; o usuário fará depois.

Hipóteses ainda não testadas (aparelho):
- Tab, setas e enter chegam ao script.
- Vírgula, ponto e ÷ (como `/`) chegam pelo `on.charIn`.
- Tecla del apaga o último caractere.
- Layout cabe na tela, sem corte.
- Todos os resultados de T1 a T4 repetidos no aparelho.

Pendências:
- Rodar a bateria no aparelho e anotar na tabela de resultados do cartão.
- Atualizar `.claude/rules/` com os candidatos a regra das etapas 1 a 3 (usuário).

Commit: "Bloco 1: bateria de testes" (hash no `git log`; o registro entra no próprio commit).

## 2026-12-01 — Renumeração dos blocos

A partir desta entrada, o bloco de parâmetros de atratividade é o Bloco 1 e os demais avançam um número. As entradas anteriores deste registro ficam com a numeração antiga (Bloco 1 = contas da implantação).

Mapa (nome antigo → nome novo):

| Antigo | Novo | Bloco |
|---|---|---|
| `00_estrutura_blocos/00_bloco_parametros_atratividade.md` | `00_estrutura_blocos/01_bloco_parametros_atratividade.md` | 00 → 1 |
| `00_estrutura_blocos/01_bloco_contas_implantacao.md` | `00_estrutura_blocos/02_bloco_contas_implantacao.md` | 1 → 2 |
| `00_estrutura_blocos/02_bloco_financiamento_producao.md` | `00_estrutura_blocos/03_bloco_financiamento_producao.md` | 2 → 3 |
| `00_estrutura_blocos/03_bloco_receitas_vendas.md` | `00_estrutura_blocos/04_bloco_receitas_vendas.md` | 3 → 4 |
| `02_scripts_lua/01_bloco_contas_implantacao.tib` | `02_scripts_lua/02_bloco_contas_implantacao.tib` | 1 → 2 |
| `02_scripts_lua/01_bloco_contas_implantacao.lua` | `02_scripts_lua/02_bloco_contas_implantacao.lua` | 1 → 2 |
| `02_scripts_lua/01_bloco_contas_implantacao_testes.md` | `02_scripts_lua/02_bloco_contas_implantacao_testes.md` | 1 → 2 |

Arquivos:
- renomeados com `git mv` os sete arquivos acima, do maior número para o menor; o `00_bloco_parametros_atratividade.md`, que ainda não tinha commit, foi incluído com `git add` antes do `git mv`;
- editados: os títulos e as menções a "Bloco N" nas quatro estruturas; no `.lua`, o comentário da linha 3 e o título da tela ("Bloco 2 - Geral"); no cartão de testes, o título, os nomes dos arquivos e o documento (`bloco_02.tns`).

Decisões:
- Autorização do usuário, só para esta tarefa, para renomear e editar as estruturas em `00_estrutura_blocos/`.
- Edição ocorrência por ocorrência, sem substituição em massa, primeiro Bloco 3 → 4, depois 2 → 3, 1 → 2 e 00 → 1.
- Sem mudança em nomes de variáveis, prefixos (`ci_`, `fp_`, `cv_`, `pa_`), funções, biblioteca `pcc3412` ou valores de teste. O `.tib` só mudou de nome.
- Conferência com grep em `01_claude_code/`: sem referências aos nomes ou números antigos, fora este registro e os arquivos `00_teste_pendencias.*` (históricos).

Hipóteses ainda não testadas:
- Nenhuma nova. O `.lua` mudou só no comentário e numa string de título.

Pendências:
- Usuário: colar o `.lua` atualizado no Script Editor do documento do bloco, Set Script e salvar, para a tela mostrar "Bloco 2 - Geral".
- Usuário: renomear o documento `bloco_01.tns` para `bloco_02.tns`, se quiser seguir o cartão de testes.
- **Candidato a regra (CLAUDE.md):** a seção "Arquivos gerados" cita `01_bloco_contas_implantacao` como exemplo, e a seção "Git" cita `Bloco 1: funcoes TI-Basic` como exemplo de commit. Com a nova numeração, o bloco de contas da implantação é o 02. O usuário ajusta o texto.

Commit: "Renumera os blocos: parametros de atratividade vira o bloco 1" (hash no `git log`; o registro entra no próprio commit).

## 2026-12-01 — Bloco 1 (parâmetros de atratividade), etapa 1: funções TI-Basic

Arquivos:
- criado `01_claude_code/02_scripts_lua/01_bloco_parametros_atratividade.tib` (três linhas: `pa_arred`, `pa_calcref`, `pa_calctat`, nesta ordem de colagem; 256, 333 e 361 caracteres).

Decisões:
- Arredondamento numa função própria do Bloco 1, `pa_arred(v,met,mult)`, com os códigos de método do `ci_arred` (escolha do usuário entre "reusar `ci_arred`" e "função própria"). Motivo: o Bloco 1 vem antes do Bloco 2 e não deve depender de uma função dele; o `ci_arred`, já testado, fica sem mudança.
- `round(...,8)` aplicado ao quociente `v/mult`, antes do `ceiling`/`floor` (ajuste do usuário): cobre o erro de ponto flutuante do valor e o da divisão.
- `met=0` testado antes da divisão e devolve `v`: com o método 0, `mult` pode ser 0.
- Arredondamento feito em % (o múltiplo é em pontos percentuais). As contas internas de `pa_calcref` e `pa_calctat` são em decimal; entradas e saídas em % ao ano, como na estrutura.
- `eq_bruta` calculada sobre `tat_arr` (já arredondada), como manda a estrutura.
- Retornos com `approx(...)`, para não sair fração exata quando a Calculator recebe só inteiros.
- Nomes conferidos no `reference-guide/INDEX.md`: `pa_arred`, `pa_calcref`, `pa_calctat`, os argumentos da estrutura e as locais (`quoc`, `efbruta`, `nombruta`, `nomliq`, `efliq`, `tatnom`, `tatef`, `tatarr`, `eqbruta`) não são verbetes. `nom` é verbete (`nom()`) e não foi usado sozinho.
- Valores esperados do teste rápido gerados por simulação das fórmulas em frações exatas (Python, fora do projeto); conferem com a tabela de testes da estrutura (T1 a T6).

Resultados informados pelo usuário — Student Software:
- Colagem das três linhas na Calculator do problema 1 de `pcc3412`, sem apagar `ci_arred` e `ci_dist`, salvar e Refresh Libraries: certo.
- T1 (`pa_calcref(12.5,1,4.5,4.5,15,1)`): igual ao esperado.
- T3a: `pa_calcref(6,2,4,4,15,1)` guardado em `tst_ref` e as três tat (tatS, tatAI, tatE) com `tst_ref[3]` e `tst_ref[4]`: iguais ao esperado (6,6 / 8,0; 7,7 / 9,3; 15,9 / 18,7).
- `pa_arred(6.6,1,0.1)` = 6.6.
- `pa_arred(6.6,0,0)` = 6.6, sem erro de divisão por zero.
- Lista devolvida por função de biblioteca guardada com `:=` numa variável e indexada (`tst_ref[3]`) como argumento de outra chamada à biblioteca. **Candidato a regra.**

Resultados — aparelho: não testado.

Hipóteses ainda não testadas:
- Todas as chamadas acima no aparelho.
- Se, sem o `round(...,8)`, o erro de ponto flutuante chegaria a acontecer na TI: não foi testado; a proteção fica por segurança.
- T2, T3b, T4, T5 e T6 ainda não foram rodados (ficam para a bateria da etapa 3).

Pendências:
- Etapa 2 (script Lua) e etapa 3 (bateria de testes) do Bloco 1.
- Teste no aparelho.

Commit: "Bloco 1: funcoes TI-Basic" (hash no `git log`; o registro entra no próprio commit).

## 2026-12-01 — Bloco 1 (parâmetros de atratividade), etapa 2: script Lua

Arquivos:
- criado `01_claude_code/02_scripts_lua/01_bloco_parametros_atratividade.lua` (721 linhas, ASCII, conferido pelo hook).

Decisões (aprovadas pelo usuário antes de programar):
- Formulário por telas, no padrão do Bloco 2: tela 1 "Referencia" (perguntas 1 a 6), tela 2 "Taxas de atratividade" (perguntas 7 a 9, numa grade: Qtd, linhas tat 1 a 3 com Mult, Base e p, e Arred.) e tela 3 "Resultado". Tab segue a ordem das perguntas da estrutura; Enter calcula de qualquer tela.
- Padrão por Enter da estrutura implementado como "campo vazio vale o padrão", mostrado entre parênteses na cor `ajuda`: Mult. ref. (1), Infl. ref. (= adiante), IR (15), p (0), Arred. (1,0.1).
- Na origem 2, Mult. ref. e Infl. ref. somem da tela; linhas tat acima da Qtd ficam apagadas e a Tab as pula.
- Validações: origem 1 ou 2; Qtd tat inteiro de 1 a 3; em cada tat, m > 0, base 1 ou 2 e 0 ≤ p < 100; método do arredondamento 0, 1, 2 ou 3; múltiplo > 0 só quando o método não é 0 (ajustes do usuário). Campos sem padrão vazios ou inválidos dão "falta valor". Na primeira falha nada é gravado e o foco vai ao campo do erro.
- Tela Resultado: referência (ef bruta, nom bruta, nom liq, ef liq) e uma linha por tat (nom, ef, arred, eq bruta), com duas casas, e legenda em fonte 7 com moeda e "depois de impostos" (texto do usuário), quebrada entre palavras se não couber.
- Planilha: A `pa_rot_ref`, B `pa_ref`, C `pa_rot_tat`, D `pa_tat_nom`, E `pa_tat_ef`, F `pa_tat_arr`, G `pa_eq_bruta`. `pa_rot_ref` e `pa_rot_tat` são rótulos fora da estrutura, aprovados pelo usuário, como o `ci_nomes` do Bloco 2.
- Entradas gravadas com os padrões aplicados (`pa_origem` a `pa_arr`); na origem 2, `pa_mult_ref` = 1 e `pa_ipca_ref` = inflação adiante, os valores passados ao `pa_calcref`.
- `pa_calctat` recebe os itens 3 e 4 do `pa_ref` devolvido pelo `math.eval`; retornos conferidos (tabela com 4 números), com faixa vermelha e código em caso de erro.

Resultados informados pelo usuário — Student Software:
- Set Script sem erro.
- Documento `bloco_01.tns` montado conforme o passo a passo: script, cálculo do T3a, planilha com as colunas A a G ligadas e teste da validação de origem 3; o usuário relata que tudo saiu como esperado, sem nenhum erro.
- Chamada encadeada pelo Lua: lista devolvida por `math.eval("pcc3412\\pa_calcref(...)")` usada como argumento de `math.eval("pcc3412\\pa_calctat(...)")`, conforme o relato. **Candidato a regra.**

Resultados — aparelho: não testado.

Hipóteses ainda não testadas:
- Número negativo passado ao `math.eval` com hífen (`tostring` de um item negativo do `pa_ref`): nenhum caso da estrutura tem valor negativo.
- Tudo no aparelho, inclusive o layout da grade da tela 2 e das colunas da tela Resultado, e as teclas.

Pendências:
- Etapa 3 do Bloco 1 (bateria de testes: T1, T2, T3a, T3b, T4, T5 e T6).
- Teste no aparelho.

Commit: "Bloco 1: script Lua" (hash no `git log`; o registro entra no próprio commit).

## 2026-12-01 — Bloco 1 (parâmetros de atratividade), etapa 3: bateria de testes

Arquivos:
- criado `01_claude_code/02_scripts_lua/01_bloco_parametros_atratividade_testes.md`;
- alterado `01_claude_code/02_scripts_lua/01_bloco_parametros_atratividade.lua` (726 linhas): função `duas(x)` na exibição da tela Resultado.

Decisões:
- Correção no `.lua`, aprovada pelo usuário: a tela usava `string.format("%.2f", x)`, que arredonda o empate para o par; no T1, `nom_liq` = 10,625 exato sairia 10.62, e a estrutura e a resolução (p. 112) dão 10,63. `duas(x)` = `string.format("%.2f", math.floor(x * 100 + 0.5 + 1e-9) / 100)`: empate para cima, e o 1e-9 cobre um 10.624999... vindo da conversão. Só muda o texto da tela; as listas `pa_*` não mudam.
- T1 e T2 sem tat na estrutura: uma tat neutra (m 1, base 1, p 0), escolha do usuário. Com ela, tat nominal = `nom_liq` e tat efetiva = `ef_liq`; os arredondados dessa tat (5,9 e 6,3) saem das fórmulas, não da estrutura, e o cartão diz isso.
- Um cartão por caso (T1, T2, T3a, T3b, T4, T5, T6), na ordem da estrutura, com o que digitar em cada campo, o esperado na tela Resultado e nas colunas A a G.
- A ordem testa também: padrões com os campos vazios (T1); campos que somem e voltam com a troca de origem; listas de 1 → 3 → 2 → 1 linhas; tecla de apagar do Mac para voltar um campo ao padrão (IR no T5, Infl. ref. no T6), com o valor padrão entre colchetes como alternativa; Infl. ref. escondido ignorado na origem 2 (T5, `pa_ipca_ref` = 4.2 na Calculator).
- Valores esperados gerados por simulação das fórmulas da estrutura em frações exatas (Python, fora do projeto); conferem com a tabela de testes da estrutura e com os oficiais de p. 78, 112 e 123.

Resultados informados pelo usuário — Student Software: todos os testes passaram, sem erros, com todos os resultados iguais ao esperado.
- T1: tela Resultado com 10.63 (exibição corrigida).
- T1 a T6: tela Resultado e colunas A a G iguais ao esperado; conferências na Calculator do T1 e do T5 iguais ao esperado.
- Tecla de apagar (⌫) do Mac esvaziou os campos no T5 e no T6, com `on.backspaceKey`, `on.deleteKey` e `on.charIn` (byte 8 ou 127) tratados juntos; qual dos três foi chamado não se sabe. Resolve, no Student Software, a pendência aberta em `lua.md`. **Candidato a regra.**
- Coluna ligada diminui quando o Lua regrava a lista com menos elementos (3 → 2 → 1 linhas). **Candidato a regra.**
- Campo escondido (Infl. ref. na origem 2) ignorado: `pa_ipca_ref` = 4.2 no T5.

Resultados — aparelho: não testado.

Hipóteses ainda não testadas:
- Se a versão anterior da exibição (`%.2f` direto) mostraria 10.62 na TI: não foi testado; a correção vale nos dois casos.
- Número negativo passado ao `math.eval` com hífen (nenhum caso da bateria tem valor negativo).
- Tudo no aparelho: teclas (tab, setas, enter, ponto, vírgula, del), layout da grade da tela 2 e das colunas da tela Resultado, e os resultados de T1 a T6.

Pendências:
- Rodar a bateria no aparelho e anotar na tabela de resultados do cartão.
- Atualizar `.claude/rules/` com os candidatos a regra das etapas 1 a 3 (usuário).

Commit: "Bloco 1: bateria de testes" (hash no `git log`; o registro entra no próprio commit).

## 2026-12-01 — Bloco 3, antes da etapa 1: decisões e taxas da estrutura

Arquivos:
- alterado `01_claude_code/00_estrutura_blocos/03_bloco_financiamento_producao.md` (12 linhas trocadas), com autorização do usuário só para esta tarefa.

Decisões (aprovadas pelo usuário):
- Taxas do Bloco 3 alinhadas ao Bloco 1: TR, juros e inflação digitadas em % ao ano; nomes `fp_taxa_tr`, `fp_taxa_juros` e `fp_taxa_ipca` (antes `fp_tx_*`, em decimal); `fp_col` divide por 100. Motivo: o mesmo tipo de dado se digita do mesmo jeito em todos os blocos, o que evita erro de 100 vezes na prova.
- Percentuais de distribuição das liberações continuam em decimal, como no Bloco 2, porque o modo 4 copia `ci_param_i`.
- Linhas alteradas: entradas 9 a 11; frase de taxas na seção "Variáveis"; as três variáveis de taxa; descrição de `fp_col`; TR, juros e Ipca nas entradas de T1 a T4. As fórmulas da seção "Cálculo" ficaram como estavam (taxa ao ano em decimal, dentro da conta).
- Bloco 3 no problema 1 de uma cópia de `bloco_02.tns` (`bloco_03.tns`), com script e planilha próprios. Motivo: as variáveis de um problema não são afetadas pelas de outros (Student Software Guidebook, p. 58).
- Se o Bloco 2 não foi calculado, Enter mostra falha e nada é gravado. Na origem 2 e no modo 4, a validação confere também `ci_mes_i`, `ci_modo_i`, `ci_param_i` e `ci_total_i` do item.
- T1: antes dele, calcular no Bloco 2 um item fictício só para ter N = 21 (nome `teste`, total 1000, mês 1, modo 1). O Caso 4 (p. 68) não tem coluna de contas da implantação.
- Bateria com um cartão extra, fora da estrutura: modo 4 copiando um item em valores (risco de resíduo antes do `ceiling`, sem caso na estrutura).
- Conversão truncada = em direção ao zero: mês 20 do Caso 4, −13.027 ÷ 1,076119 = −12.105,5 e o oficial é (12.105); `iPart(-1.234)` = −1 (Reference Guide, iPart(), p. 99).

Hipóteses ainda não testadas:
- Dois scripts Lua no mesmo problema, com o do Bloco 3 lendo por `var.recall` listas gravadas pelo do Bloco 2.
- Retorno do `var.recall` para variável que não existe (o manual não diz; Lua API, 18.4, p. 66).

Pendências:
- Etapas 1, 2 e 3 do Bloco 3.

Commit: entra no commit "Bloco 3: funcoes TI-Basic", junto com a etapa 1.

## 2026-12-01 — Bloco 3, etapa 1: funções TI-Basic

Arquivos:
- criado `01_claude_code/02_scripts_lua/03_bloco_financiamento_producao.tib` (uma linha, `fp_col`, 891 caracteres, ASCII).

Decisões:
- Só `fp_col` no `.tib`: `ci_arred` e `ci_dist` já estão na biblioteca (Bloco 2) e não mudaram.
- `fp_col(lib,tr,jur,ipca,mpag,met,mult,conv,col)` com os argumentos da estrutura; `lib` positivo (o Lua inverte o sinal do `ci_dist`); N = `dim(lib)`; taxas em % ao ano, divididas por 100.
- Ordem das contas da estrutura: ajuste da TR sobre o saldo anterior; juros sobre saldo anterior + ajuste; saldo = anterior + ajuste + liberação; no mês do pagamento, pagamento = −saldo e o saldo seguinte é 0.
- Arredondamento do ajuste e dos juros pelo `ci_arred` do Bloco 2, sobre o valor positivo, com o sinal dos juros trocado depois.
- Conversão truncada com `iPart`, que trunca em direção ao zero (Reference Guide, iPart(), p. 99, exemplo lido da imagem); `floor` daria −12.106 no mês 20 do Caso 4.
- `approx()` nas taxas mensais e no deflator: com `jur` inteiro, a Calculator manteria (28/25)^(1/12) exato antes do `ceiling` (Reference Guide, approx(), p. 17).
- Lista montada com `newList` e `seq(when(...))`, como no `ci_dist`.
- Nomes (função, argumentos e locais) conferidos no `reference-guide/INDEX.md`: nenhum é verbete.
- Valores esperados gerados por simulação em Python, com 40 dígitos, fora do projeto: T1 a T4 iguais aos da estrutura; menor folga até um inteiro antes de `ceiling` ou `iPart` = 0,0005.

Resultados informados pelo usuário — Student Software (Calculator de outro documento, `tst_lib` = liberações do T1):
- `-pcc3412\ci_dist(...)` com sinal negativo antes da chamada de biblioteca: lista positiva, igual ao esperado. **Candidato a regra.**
- `fp_col` colunas 1 a 6 do T1: iguais à p. 68, inclusive os 21 deflatores (6 casas).
- `iPart` em `fp_col` coluna 6: −12105.533 → −12105, em direção ao zero. **Candidato a regra.**
- `conv` = 0: 498.768... e −12105.533..., sem truncar.
- `sum(...)` da coluna 2: −905. As listas das colunas 3, 4 e 6 somam −12904, −1109 e −725 (somas conferidas no chat, não digitadas).
- `If` dentro de `If`, em linha, dentro de `Func`: funcionou (coluna 6 com `conv` 1 e 0). **Candidato a regra.**
- Coluna 2 digitada por engano com o rótulo e a lista esperada colados no comando (`...*juros*{...}`): a CAS tratou `juros` como símbolo; os elementos saíram como quadrados (25, 100, ..., 15129), o que confirma valor e sinal. Nos cartões da etapa 3, cada comando fica em bloco próprio.

Resultados — aparelho: não testado.

Hipóteses ainda não testadas:
- Tempo de seis chamadas de `fp_col` (N ≈ 21) no aparelho.
- Tudo acima no aparelho.

Pendências:
- Etapa 2 (script Lua) e etapa 3 (bateria de testes) do Bloco 3.
- Teste no aparelho.

Commit: "Bloco 3: funcoes TI-Basic" (hash no `git log`; o registro entra no próprio commit).

## 2026-12-01 — Reorganização de 02_scripts_lua: uma pasta por bloco

Tarefa intercalada na etapa 2 do Bloco 3, a pedido do usuário. O script do Bloco 3 não mudou.

Estrutura nova (nome da subpasta = nome base dos arquivos do bloco; os nomes dos arquivos não mudaram):

```
01_claude_code/02_scripts_lua/
  00_teste_pendencias/                 .tib, .lua, _testes.md
  01_bloco_parametros_atratividade/    .tib, .lua, _testes.md
  02_bloco_contas_implantacao/         .tib, .lua, _testes.md
  03_bloco_financiamento_producao/     .tib, .lua (o _testes.md entra na etapa 3)
```

Arquivos:
- movidos com `git mv` (10): os três de `00_teste_pendencias`, os três do Bloco 1, os três do Bloco 2 e `03_bloco_financiamento_producao.tib`;
- movido com `mv`, sem commit: `03_bloco_financiamento_producao.lua` (etapa 2 em andamento; entra no commit "Bloco 3: script Lua");
- a pasta `01_claude_code/02_scripts_lua/.claude/` (com `.cc-writes`) e a de `01_claude_code/.claude/` não foram tocadas.

Decisões:
- Referências a caminhos nos arquivos movidos: só nomes de arquivo, sem pasta (linha "Arquivos:" dos cartões; `.tib` e `.lua` nos passos). Como cada cartão fica na mesma pasta do seu `.tib` e `.lua`, nada foi alterado.
- Entradas anteriores deste registro mantêm os caminhos antigos (registro só aceita entradas novas).
- As estruturas em `00_estrutura_blocos/` não citam `02_scripts_lua` (grep).
- Hook `.claude/hooks/conferir_fonte.py` não alterado: a linha 15 (`if PASTA_FONTES not in arquivo or not arquivo.endswith((".tib", ".lua"))`) testa se `01_claude_code/02_scripts_lua/` aparece em qualquer ponto do caminho, então continua conferindo `.tib` e `.lua` nas subpastas. O hook `exigir_registro.py` só usa o caminho do `registro.md`.

O que o usuário cola (arquivos que só ele edita; textos completos entregues no chat):
- `CLAUDE.md`, tabela "Pastas": "códigos gerados: TI-Basic" → "códigos gerados, numa subpasta por bloco (`<bloco>/`): TI-Basic".
- `CLAUDE.md`, "Arquivos gerados": "Salve em `01_claude_code/02_scripts_lua/`, com o nome do arquivo de estrutura do bloco. Exemplo, para `02_bloco_contas_implantacao.md`:" → "Salve em `01_claude_code/02_scripts_lua/<bloco>/`, com o nome do arquivo de estrutura do bloco (pasta e arquivos). Exemplo, para `02_bloco_contas_implantacao.md`, na pasta `01_claude_code/02_scripts_lua/02_bloco_contas_implantacao/`:".
- `.claude/rules/tibasic.md`, "Formato de colagem": `01_claude_code/02_scripts_lua/<bloco>.tib` → `01_claude_code/02_scripts_lua/<bloco>/<bloco>.tib`.
- `.claude/rules/lua.md`, primeiro item: `01_claude_code/02_scripts_lua/<bloco>.lua` → `01_claude_code/02_scripts_lua/<bloco>/<bloco>.lua`.
- Ficaram como estão, porque a pasta `02_scripts_lua/` continua certa: a regra de escrita e a de `git add` do `CLAUDE.md`.

Hipóteses ainda não testadas:
- Nenhuma nova: não há mudança de código.

Pendências:
- Usuário: colar os três textos e commitar.
- Retomar a etapa 2 do Bloco 3: Set Script e primeiro cálculo do T1; depois, entrada da etapa 2 e commit "Bloco 3: script Lua".

Commit: "Reorganiza 02_scripts_lua: uma pasta por bloco" (hash no `git log`; o registro entra no próprio commit).

## 2026-12-01 — Bloco 3, etapa 2: script Lua

Arquivos:
- criado `01_claude_code/02_scripts_lua/03_bloco_financiamento_producao/03_bloco_financiamento_producao.lua` (851 linhas, ASCII, conferido pelo hook). Criado antes da reorganização das pastas e movido com `mv`; conteúdo sem mudança.

Decisões (aprovadas pelo usuário antes de programar):
- Telas no padrão dos Blocos 1 e 2, na ordem das perguntas da estrutura: tela 1 "Liberacoes" (Valor, Contrato, Origem, Meses ou Item e Defas. na mesma linha, Modo, Param.), tela 2 "Taxas e pagamento" (Arred. lib, TR, Juros, Ipca, Pagto mes, Arr. contas e Conv. na mesma linha) e tela 3 "Resultado". Campo vazio vale o padrão entre parênteses: Arred. lib (1,1,1), Arr. contas (1,1), Conv. (1).
- Contrato opcional (decisão do usuário): vazio grava `fp_mes_contrato = "-"`; preenchido, inteiro de 0 a N.
- Leitura do Bloco 2 por `var.recall` dentro de `pcall`; retorno que não é número ou tabela conta como "não calculado". Validação 1: `ci_qtd_periodos` inteiro ≥ 1 e `ci_soma` com N elementos; senão, faixa "Calcule o Bloco 2 antes" e nada é gravado.
- Origem 2: exige `ci_mes_i`, `ci_modo_i` e `ci_total_i`; `ci_param_i` só quando o item está no modo 2 ou 3, para copiar item no modo 1 sem depender do `var.recall` de lista vazia.
- Modo 4: item igual → `ci_dist` modo 1; item percentual → modo 2 com `ci_param_i`; item em valores → modo 2 com cada percentual em texto `valor/total`, para a TI fazer a divisão.
- Validações na ordem dos campos: as 6 da estrutura, mais contrato, origem, modo 4 só com origem 2, arredondamentos (como Blocos 1 e 2), taxas > −100 e Conv. 0 ou 1. Na primeira falha, foco no campo e nada gravado.
- Liberações = `0 - res[j]` sobre o retorno do `ci_dist`: nenhum `-0` e nenhum número com hífen passado ao `math.eval`.
- Uma chamada ao `ci_dist` e seis ao `fp_col`; retornos conferidos (tabela com N números).
- `fp_total_base`, `fp_totais` (6) e `fp_perc` (4, em %) somados no Lua, em vez do `math.eval` da estrutura (decisão do usuário).
- Lista de textos `fp_rotulos` (6 rótulos), fora da estrutura, aprovada pelo usuário, como `ci_nomes` e `pa_rot_tat`.
- Planilha: A `ci_meses`; B a I `fp_lib`, `fp_saldo`, `fp_juros`, `fp_pag`, `fp_mov_nom`, `fp_deflator`, `fp_mov_base`, `fp_total_base`; J `fp_rotulos`; K `fp_totais`; L `fp_perc`. TOTAL e % em colunas próprias, como no Bloco 2.
- Tela Resultado: N, contrato e mês do pagamento; TOTAL das 6 colunas e % das 4 primeiras; linha de ajuda com a moeda (nominal ou moeda da base).
- Correção do usuário na proposta: no T1, "Implant. + financ." = −1.725 (−1.000 do item fictício do Bloco 2 − 725), não −725.
- Documento: `bloco_03.tns`, cópia de `bloco_02.tns`; script do Bloco 3 numa página nova do problema 1 (Insert > Page e depois Insert > Script Editor > Insert Script), sem colar sobre a página do Bloco 2, que tem o script dele.

Resultados informados pelo usuário — Student Software:
- Set Script sem erro.
- T1 (Bloco 2 com o item fictício, N = 21): cálculo "tudo certo e de acordo com o esperado" (tela Resultado: 12700, −905, −12904, −1109, −725, −1725 e os %).
- Dois scripts Lua no mesmo problema: o do Bloco 3 leu por `var.recall` as variáveis gravadas pelo script do Bloco 2 (`ci_qtd_periodos`, `ci_soma`), porque o T1 usou N = 21 e o total −1725. **Candidato a regra.**

Resultados — aparelho: não testado.

Hipóteses ainda não testadas:
- Planilha do Bloco 3 ligada às listas `fp_*` (o usuário não relatou a montagem).
- Retorno do `var.recall` para variável inexistente (validação "Bloco 2 calculado" sem o Bloco 2).
- Origem 2 e modo 4 (T2, T3, variante do T4), inclusive item em valores com `valor/total` (cartão extra).
- `var.store` de texto (`"-"`) numa variável que antes tinha número (`fp_mes_contrato`).
- Tempo das sete chamadas à biblioteca no aparelho.

Pendências:
- Etapa 3 (bateria de testes) do Bloco 3.
- Teste no aparelho.

Commit: "Bloco 3: script Lua" (hash no `git log`; o registro entra no próprio commit).

## 2026-12-01 — Bloco 3, etapa 3: bateria de testes

Arquivos:
- criado `01_claude_code/02_scripts_lua/03_bloco_financiamento_producao/03_bloco_financiamento_producao_testes.md` (605 linhas).

Decisões:
- Um cartão por caso da estrutura (T1, T2, T3, T4 e variante do T4), mais o cartão extra do modo 4 com item em valores, aprovado antes.
- Cada cartão diz o que calcular antes no Bloco 2, com todos os campos: T1 com o item fictício (N = 21); T2 com os itens do T1 do Bloco 2; T3 com o T4 do Bloco 2; T4, variante e extra com o T3 do Bloco 2.
- Lacuna da estrutura no T2, resolvida pelo usuário: o T1 do Bloco 2 tem N = 17, mas o T2 do Bloco 3 precisa de N = 19 (liberações até o mês 18, pagamento no mês 19). O Bloco 2 é recalculado com os mesmos itens e N = 19, meses 18 e 19 zerados. O cartão explica: o financiamento vai além das contas da implantação, e o N tem de cobrir o prazo inteiro, até o pagamento. Com isso, o total da estrutura fecha (−30.160 − 676 = −30.836). A estrutura não mudou.
- Cartão extra (parâmetros aprovados pelo usuário): item 1 do T3 do Bloco 2 (valores 10100, 1200, 1200, 1200; total 13700), financiamento 13700, defasagem 0, modo 4, `fp_arr` {1, 1, 1}, TR 3, juros 12, Ipca 4,2, pagamento no mês 5, contrato vazio.
- Campos com padrão (Arred. lib, Arr. contas, Conv.) digitados nos cartões, para não depender do teste anterior.
- Comandos da Calculator em blocos próprios, sem texto na mesma linha (lição do Teste 3 da etapa 1).
- Esperados gerados por simulação do algoritmo da estrutura (Python, 40 dígitos, fora do projeto); as tabelas mês a mês foram inseridas no cartão pelo próprio script, sem transcrição à mão. T1 a T4 conferem com a estrutura. Fora os casos exatos do cartão extra, a menor folga até um inteiro antes de `ceiling` ou `iPart` é 0,0005.
- Os % de T2 a T4 e todo o cartão extra saem das regras da estrutura, sem gabarito; o cartão diz isso.

Resultados informados pelo usuário — Student Software: todos os testes deram certo (T1, T2, T3, T4, variante do T4 e cartão extra). No cartão extra, o primeiro relato foi de diferença; o usuário refez o passo a passo e informou que o erro tinha sido dele, e que o resultado bateu.
- Modo 4 com item em valores: liberações 10100, 1200, 1200, 1200, sem resíduo antes do arredondamento para cima, com os percentuais mandados ao `math.eval` como texto `valor/total`. **Candidato a regra.**
- Modo 4 com item percentual (T2, T3) e origem 2 com modo 1 (variante do T4): iguais ao esperado.
- `var.store` de texto (`"-"`) numa variável que antes tinha número (`fp_mes_contrato`): aceito. **Candidato a regra.**
- Coluna ligada encolhe de 21 para 19 linhas quando o Lua regrava as listas (T1 → T2).

Resultados — aparelho: não testado.

Hipóteses ainda não testadas:
- Retorno do `var.recall` para variável inexistente (validação "Bloco 2 calculado" sem o Bloco 2): nenhum cartão tem esse caso.
- Tudo no aparelho: teclas, dois scripts no mesmo problema, tempo das sete chamadas à biblioteca e layout das três telas.

Pendências:
- Rodar a bateria no aparelho e anotar na tabela de resultados do cartão.
- Atualizar `.claude/rules/` com os candidatos a regra das etapas 1 a 3 do Bloco 3 (usuário).

Commit: "Bloco 3: bateria de testes" (hash no `git log`; o registro entra no próprio commit).

## 2026-12-01 — Regras: candidatos a regra do Bloco 3

Arquivos (editados pelo usuário, com o texto completo proposto no chat; commit feito por Claude a pedido do usuário):
- alterado `.claude/rules/tibasic.md` (3 linhas novas);
- alterado `.claude/rules/lua.md` (3 linhas novas).

Decisões:
- Entraram os seis candidatos a regra do Bloco 3, com data e bloco: em `tibasic.md`, `If` dentro de `If` em linha numa `Func`, sinal negativo antes de chamada à biblioteca e `iPart` truncando em direção ao zero; em `lua.md`, expressão `valor/total` dentro de lista no `math.eval` sem resíduo, `var.store` de texto sobre variável numérica e dois scripts Lua no mesmo problema enxergando as mesmas variáveis.
- Ficaram de fora: a coluna que encolhe de 21 para 19 linhas (a regra já cobre crescer e encolher) e o retorno do `var.recall` para variável inexistente (não testado).
- Conferência antes do commit: os dois arquivos colados são iguais, byte a byte, ao texto entregue, gerado por troca exata de trecho e conferido com `diff`.

Hipóteses ainda não testadas:
- Nenhuma nova.

Pendências:
- Rodar as baterias dos Blocos 1, 2 e 3 no aparelho.

Commit: "Regras: resultados confirmados no Bloco 3 (Student Software)" (hash no `git log`; o registro entra no próprio commit).

## 2026-12-01 — Bloco 4, antes da etapa 1: decisões e estrutura

Arquivos:
- alterado `01_claude_code/00_estrutura_blocos/04_bloco_receitas_vendas.md` (4 linhas trocadas e 1 nova), com autorização do usuário só para esta tarefa.

Decisões (aprovadas pelo usuário):
- Nomes da estrutura mantidos, inclusive os de três `_` (`cv_pct_1_2`, `cv_ppm_tipo_1`, `cv_rol_qtd_parc`). Todos com até 16 caracteres; `cv_imp` com 6 (limite de objeto de biblioteca: 15). Nenhuma função da biblioteca tem três `_`.
- Percentuais do Bloco 4 todos em decimal (impostos, desconto, corretagem, pp&m como % da RBV, % das unidades, % das parcelas do lote e da ROL, percentuais por mês), pela regra do Bloco 3: nenhum é taxa ao ano. O Lua vai recusar valor maior que 1 nos campos de impostos, desconto, corretagem, pp&m tipo 2 e % das unidades, contra o erro de 100 vezes. `cv_perc` em %, como `ci_perc`.
- Estrutura: `cv_ppmg_valor`, `cv_ppm_valor_l` e `cv_valor_l` passam a dizer "em decimal", com exemplo (0,045 e 0,70); eram as únicas sem formato.
- Saída nova `cv_rlote_l` (lista, soma das parcelas do lote l, mês a mês), pedida pelo usuário para a coluna "receita bruta" por venda do quadro 3 das provas de 2021; na seção Saídas e no passo 6 do cálculo. Um `_` só; não é verbete.
- `cv_rec_liq` não muda de nome: será a entrada do futuro Bloco 5 (investimento × retorno), junto com `fp_total_base`.
- Documento: `bloco_04.tns`, cópia de `bloco_03.tns`; Bloco 4 no problema 1, com script e planilha em páginas novas no fim. É o documento da prova, com os Blocos 2, 3 e 4. Na prova, o N do Bloco 2 é o último mês do ciclo inteiro.
- Telas (detalhe na proposta da etapa 2): Geral; Preparo e pp&m geral; por lote, "Lote l" e "Lote l - parcelas"; no modo 2, "ROL - parcelas" (forma 2b); Resultado. Item distribuído em duas linhas: [valor ou % | Modo | Arred.] e [Meses | Param.]. Indicador "k/T" no título.
- % do T1: segue a estrutura (104,65 e −4,65). A resolução (p. 103) mostra 104,66 e −4,66; a soma dos nove % arredondados das colunas dá 104,66 e 100 − 104,66 = −4,66 (dedução, não está no material).
- N dos testes: T1 com os itens do T1 do Bloco 2 e N = 19 (repasses no mês 19); T2 e T3 com o T4 do Bloco 2 (N = 18); T4 e T5 com o item fictício (N = 21).
- T3 em dois cartões, com e sem corretagem na venda ao investidor: a Prova 2 de 2021 não diz se essa venda paga corretagem.
- Modo 2: `cv_receita`, `cv_fluxo` e `cv_imp_col` = N zeros ("colunas não usadas").
- Validação 4 ao pé da letra: lotes na forma 3 somam 100%, o que impede misturar a forma 3 com as outras.
- Item com um único mês: o Lua passa método 0 ao `ci_dist`, que devolve o total exato.
- Totais (% × preço) mandados ao `ci_dist` como texto, para a TI calcular em decimal: no Lua, 0,7 × 42.000 = 29.399,999999999996.

Resultados informados pelo usuário — Student Software:
- Três `_` no nome, na Calculator: `tst_a_b_c:=7` → 7; `tst_l_a_b:={1,10,100}`; `tst_l_a_b[2]` → 10 (captura de tela).

Hipóteses ainda não testadas:
- Três `_` numa coluna de planilha ligada e no `var.store` do Lua (confirmação no primeiro Enter da etapa 2).
- Expressão em texto no argumento `tot` do `ci_dist` (só testada dentro da lista de percentuais, Bloco 3).

Pendências:
- Etapas 1, 2 e 3 do Bloco 4.

Commit: entra no commit "Bloco 4: funcoes TI-Basic", junto com a etapa 1.

## 2026-12-01 — Bloco 4, etapa 1: funções TI-Basic

Arquivos:
- criado `01_claude_code/02_scripts_lua/04_bloco_receitas_vendas/04_bloco_receitas_vendas.tib` (uma linha, `cv_imp`, 618 caracteres, ASCII, conferido pelo hook).

Decisões:
- Só `cv_imp` no `.tib`: `ci_arred` e `ci_dist` já estão na biblioteca e não mudaram.
- `cv_imp(rec,pct,met,mult,aju)`: imposto de cada mês com receita = `ci_arred(pct × receita)`; com ajuste, o último mês com receita recebe `pct × sum(rec)` − soma dos outros (regra 3 dos impostos da estrutura). Sem ajuste com `aju = 0` ou método 0, como no `ci_dist`. Receita toda zerada devolve zeros. Retorno `approx(-lista)`.
- `If` dentro de `If` em linha (validado no Bloco 3), em vez de `and (... or ...)`, não testado.
- `sum()` conferido no Reference Guide (verbete sum(), p. 186). Nomes da função, dos argumentos e das locais (`ultimo`, `ajusta` e os do `ci_dist`) conferidos no `reference-guide/INDEX.md`: nenhum é verbete.
- Esperados do teste rápido gerados por simulação do algoritmo em frações exatas (Python, fora do projeto); o Teste 1 confere com a estrutura e com a p. 103 da resolução.

Resultados informados pelo usuário — Student Software (colagem em `pcc3412`, salvar, Refresh Libraries; chamadas em outro documento):
- Teste 1 (`{1,1,1}`): {0,0,0,0,0,−45,−45,−45,−44,0,0,0,0,0,−16,−16,−16,−15,−1438}; `sum` = −1680. Igual ao esperado.
- Teste 2 (`{1,1,0}`): soma −1686. Igual ao esperado.
- Teste 3 (`{0,1,1}`): {..., −44.4, −44.4, −44.4, −43.2, ..., −15.2, −15.2, −15.2, −14.88, −1443.12}. Igual ao esperado.
- Teste 4 (receita zerada): {0,0,0}. Igual ao esperado.

Resultados — aparelho: não testado.

Hipóteses ainda não testadas:
- `cv_imp` chamado pelo Lua com `math.eval` (etapa 2).
- Tudo acima no aparelho.

Pendências:
- Etapa 2 (script Lua) e etapa 3 (bateria de testes) do Bloco 4.
- Teste no aparelho.

Commit: "Bloco 4: funcoes TI-Basic" (hash no `git log`; o registro entra no próprio commit).

## 2026-12-01 — Bloco 4, etapa 2: script Lua

Arquivos:
- criado `01_claude_code/02_scripts_lua/04_bloco_receitas_vendas/04_bloco_receitas_vendas.lua` (1.399 linhas, ASCII, conferido pelo hook);
- alterado `01_claude_code/00_estrutura_blocos/04_bloco_receitas_vendas.md` (2 linhas novas em Saídas: `cv_ppm_tot` e `cv_cor_tot`), com autorização do usuário.

Decisões (aprovadas pelo usuário antes de programar):
- Telas: Geral; modo 1: Preparo e pp&m geral, Lote l e Lote l - parcelas (só os lotes até "Lotes"); modo 2, forma 2: ROL - parcelas; Resultado. Item distribuído em duas linhas: [valor ou % | Modo | Arred.] e [Meses | Param.]. Título com o nome da tela e "k/T". Campos que não se aplicam ficam apagados e a Tab os pula.
- Padrões (campo vazio): Arred. e Arr. imp. (1,1,1); Desc. (0); Prep. (0) = não tem; pp&m (0) = não tem; Corr. (0) = não paga; Preco tot. e Unid. opcionais, gravados como 0 quando vazios; Nome (lote l).
- Validações: as 9 da estrutura, mais percentuais em decimal (valor > 1 recusado com "em decimal, ex. 0.04"), arredondamento (como no Bloco 3) e Bloco 2 calculado (`ci_qtd_periodos` e `ci_meses` com N elementos). Na primeira falha, nada é gravado e o foco vai ao campo.
- Falha interrompida com `error({m, k})` e apanhada por `pcall`; o foco vai ao campo da chave `k`, procurado em todas as telas.
- Preços, RBV e totais dos itens mandados ao `ci_dist` como texto, calculados pela TI; RBV e pp&m tipo 2 fechados depois de lidos todos os lotes. Item com um só mês: método 0.
- Gravação: saídas primeiro (todas, com zeros nos não usados), depois entradas (só as usadas, como no Bloco 2).
- Saídas novas pedidas pelo usuário: `cv_ppm_tot` e `cv_cor_tot` (na estrutura). Fora da estrutura, aprovadas: `cv_rotulos` (33 rótulos) e, para a página "quadro", `cv_q_rotulos`, `cv_q_totais` e `cv_q_perc` (9 elementos: preparo, pp&m, L1 a L4 com o nome, corretagem, impostos, depois de impostos).
- Ordem de `cv_totais`/`cv_perc` (33): preparo, pp&m geral, lotes 1 a 4 (parcelas 1 a 3, receita, pp&m, corretagem), receita total, fluxo das vendas, impostos, ROL parcelas 1 a 3, depois de impostos.
- Tela Resultado: N, RBV (ou soma da ROL) e moeda; TOTAL e % de cada lote (`cv_rlote_l`), preparo, pp&m, corretagem, fluxo das vendas, impostos e depois de impostos; até 10 linhas, sem a linha de teclas.
- Planilha em duas páginas no problema 1 de `bloco_04.tns` (pedido do usuário): "quadro", na ordem do quadro 3 das provas de 2021 (A `ci_meses`, B `cv_prep_col`, C `cv_ppm_tot`, D a G `cv_rlote_1` a `cv_rlote_4`, H `cv_cor_tot`, I `cv_imp_col`, J `cv_rec_liq`, K a M `cv_q_*`); "detalhe", com as 37 colunas (A a AK).
- `math.min` trocado por laço: não está na lista de `lua.md`.

Resultados informados pelo usuário — Student Software ("tudo certo, tudo bateu"):
- Set Script sem erro, com 1.399 linhas.
- T1 (Caso 6, Bloco 2 com N = 19): tela Resultado igual ao esperado (29400, 12600, −840, −1470, −1890, 37800, −1680, 36120 e os %).
- Página "quadro", colunas A a M: iguais ao esperado.
- Nomes com três `_` gravados pelo `var.store` (faixa verde, sem "Nao gravou") e ligados na planilha, conforme o relato. **Candidato a regra** (com o teste da Calculator da entrada "antes da etapa 1").
- Expressão em texto no argumento `tot` do `ci_dist` (`0.15*((29400)*(1-0))`): sem resíduo no T1. **Candidato a regra.**
- `cv_imp` chamado pelo Lua com `math.eval`: impostos iguais ao esperado. **Candidato a regra.**
- `error` com tabela, apanhado por `pcall`: não houve falha no T1, então este caminho não foi exercitado.

Resultados — aparelho: não testado.

Hipóteses ainda não testadas:
- Página "detalhe": começada pelo usuário, deixada para depois; o limite de 37 colunas numa planilha não foi confirmado.
- Validações e caminho do `error`/`pcall` (nenhum caso com erro rodado).
- Modo 2 (formas 2a e 2b), forma 2 e forma 3 de preço, pp&m tipo 2, desconto (T2 a T5).
- Tudo no aparelho: layout das telas de 4 campos por linha, tempo das chamadas à biblioteca e das gravações.

Pendências:
- Terminar a página "detalhe" (usuário).
- Etapa 3 (bateria de testes) do Bloco 4.
- Teste no aparelho.

Commit: "Bloco 4: script Lua" (hash no `git log`; o registro entra no próprio commit).

## 2026-12-01 — Bloco 4, etapa 3: bateria de testes

Arquivos:
- criado `01_claude_code/02_scripts_lua/04_bloco_receitas_vendas/04_bloco_receitas_vendas_testes.md` (786 linhas).

Decisões:
- Um cartão por caso da estrutura: T1, T2, T3 em dois cartões (T3a com corretagem, T3b sem; decisão c), T4 e T5. Mais a variante do T1 com preços na forma 3, que a estrutura dá como alternativa.
- Bloco 2 antes de cada teste, com o N do prazo inteiro: T1 e variante com os itens do Caso 6 e N = 19; T2, T3a e T3b com o T4 do Bloco 2 (N = 18); T4 e T5 com o item fictício (N = 21).
- Ordem escolhida para testar também a planilha encolhendo (19 → 18) e crescendo (18 → 21), os campos que apagam e acendem, e o caminho de erro (`error`/`pcall`): no T2, Impostos `4` antes de `0.04`, com faixa vermelha esperada e nada gravado.
- Cada cartão traz todos os campos que mudam em relação ao teste anterior, a tela Resultado, a página "quadro" linha a linha (A a J) e as colunas K a M. Da página "detalhe", ainda não montada, só as linhas de AI a AK com TOTAL diferente de 0.
- Conferências na Calculator, em blocos próprios: `cv_rec_1_2`, `cv_preco_1`, `cv_rbv`, `cv_ppmg_col`, `cv_preco_2`, `cv_rol_col_1`.
- Esperados gerados por simulação do algoritmo da estrutura em frações exatas (Python, fora do projeto); as tabelas mês a mês foram inseridas no cartão pela própria simulação, sem transcrição à mão. T1 confere com a p. 103 (salvo 104,65 e −4,65, decisão a); T2, T3a e T3b conferem com a estrutura; T4 e T5 com a ROL de 29.300. Os % de T2 a T5 saem da regra da estrutura, sem gabarito.

Resultados informados pelo usuário:
- Bateria ainda não rodada. Commit e push feitos a pedido do usuário antes do teste, para guardar o cartão.

Hipóteses ainda não testadas:
- Todos os cartões (T1 já conferido na etapa 2, só a tela Resultado e a página "quadro").
- Caminho de erro (`error`/`pcall`) e validações.
- Modo 2, preços nas formas 2 e 3, pp&m tipo 2, desconto.
- Página "detalhe" com 37 colunas.
- Tudo no aparelho.

Pendências:
- Rodar a bateria no Student Software e anotar na tabela de resultados; acrescentar uma entrada com os resultados.
- Terminar a página "detalhe" (usuário).
- Teste no aparelho.
- Atualizar `.claude/rules/` com os candidatos a regra do Bloco 4 (usuário).

Commit: "Bloco 4: bateria de testes" (hash no `git log`; o registro entra no próprio commit).

## 2026-12-01 — Bloco 5, antes da etapa 1: decisões

Arquivos:
- nenhum alterado. A estrutura `01_claude_code/00_estrutura_blocos/05_bloco_investimento_retorno.md` (do usuário, ainda fora do git) não foi tocada; os desvios aprovados ficam registrados aqui.

Conferência do método:
- Simulação da estrutura em Python, fora do projeto: T1 a T5 reproduzem todos os esperados da estrutura. T2: TIR 21,76; IPronto 27.865,64 e 27.813,08; TRR 15,82 e 15,96. T3: TIR 24,66; IPronto 16.269,31 e 16.255,81; TRR 21,56 e 21,62. T4a: 5.861 e 7.211; TIR 20,02 e 29,74. T4b: 6.516 e 6.556; TIR da empresa 19,71. T5: 19.466, (23.918), TIR 22,31, IPronto 19.308,62, TRR 16,36.
- Sinais conferidos nas páginas do PDF: Resolução Completa, p. 111 (investimento positivo, retorno negativo, fluxo para TRR com (16.269) no mês 1 e retornos positivos); slides 81 e 83 (PDF p. 82 e 84).

Decisões (aprovadas pelo usuário):
- Números negativos mandados ao `math.eval` como `(0-x)`: só subtração, já confirmada (`(1-0)`, Bloco 4). Hífen como sinal no `math.eval` não foi testado. Só `iv_col` recebe negativos; as taxas recebem listas positivas (investimento e retorno em valor absoluto).
- Listas dos outros blocos lidas por `var.recall` e somadas no Lua, como `fp_total_base` no Bloco 3.
- Lista digitada (origem 3): `tonumber` em cada valor, `math.eval` só para expressão; o U+2212 também é aceito como sinal (hipótese para a tecla [(-)] do aparelho; Lua API, 12.2 evalStr, p. 52).
- `iv_tir(inv,rab)` e `iv_ipr(inv,tc)` no lugar de `iv_taxas`: um `nSolve` por chamada, retorno conferido pelo Lua, e `iv_tir` reaproveitada para TRR, TIR da fonte e TIR da empresa. TRR = `iv_tir({IPronto,0,...,0},rab)`, equivalente à equação da estrutura (IPronto/(1+t) = Σ Rk/(1+t)^k).
- Intervalo do `nSolve`: −0,5 a 1 ao mês, chute 0,01 (a estrutura dizia 0 a 1). Motivo: TIR negativa com resultado negativo, e TIR da fonte quando o retorno não basta. Sem solução, o `nSolve` devolve "no solution found" (Reference Guide, nSolve(), p. 132), e o Lua recebe algo que não é número.
- `irr()` fora do código.
- Documento: `bloco_05.tns`, cópia de `bloco_04.tns`; problema 1, páginas novas no fim: script, planilha "IR" e planilha "limite".
- Saída nova `iv_meses` = {1, ..., N}: na origem 3, o N vem da lista digitada.
- Colunas "<aux>" positivas, como "retorno da SPE: parceiros / companhia" do slide 81.
- Pagamento à fonte = mín(Rk, teto(Sk)); saldo seguinte = máx(0, Sk − pagamento).
- Saídas novas `iv_rotulos` e `iv_valores` (totais e taxas), como os rótulos e totais dos Blocos 3 e 4.
- Página "IR" na ordem do quadro 3 da Prova 2 de 2021 (pedido do usuário): A `iv_meses` | B `cv_rec_liq` | C `fp_total_base` | D `iv_mov` | E `iv_fluxo` | F `iv_inv` | G `iv_ret` | H `iv_ip_ret` | I `iv_rotulos` | J `iv_valores`. Na origem 3, B e C mostram o que estiver gravado pelos outros blocos e não são conferidas no cartão.
- Página "limite": A `iv_meses` | B `iv_inv` | C `iv_ret` | D `iv_inv_acum` | E `iv_desemb` | F `iv_adic` | G `iv_aux_fonte` | H `iv_aux_emp`.
- Telas: "Entradas" (Origem e TC %; Movim.; Limite e Solucao; Taxa fonte %), "Resultado" (TIR em destaque, pedido do usuário: na prova ela vem dada no quadro 3 e confere os quadros 2 e 3) e "Limite" (só com limite). Validações: as 7 da estrutura, mais Origem 1 a 3, Solucao inteira de 0 a 2 e números válidos; na primeira falha, nada é gravado.

Hipóteses ainda não testadas:
- `nSolve` com intervalo negativo dentro de `Func`; tempo de 2 a 4 `nSolve` por Enter no aparelho.
- Caractere que a tecla [(-)] do aparelho manda ao `on.charIn`.

Pendências:
- Etapas 1, 2 e 3 do Bloco 5.

Commit: entra no commit "Bloco 5: funcoes TI-Basic", junto com a etapa 1.

## 2026-12-01 — Bloco 5, etapa 1: funções TI-Basic

Arquivos:
- criado `01_claude_code/02_scripts_lua/05_bloco_investimento_retorno/05_bloco_investimento_retorno.tib` (3 linhas: `iv_col` com 537 caracteres, `iv_tir` com 227, `iv_ipr` com 186; ASCII, conferido pelo hook).

Decisões:
- `iv_col(mov,col)`: col 1 = `cumulativeSum(mov)`; col 2 = M(k−1) − Mk, com Mk = `min(minant,fluxo[indx])` e M0 = 0; col 3 = G(k−1) − Gk, com Gk = máx(0, `min(mid(fluxo,indx))` − Mk). Lista montada com `newList` e `seq(when(...))`, como no `ci_dist`. Retorno `approx`.
- `iv_tir(inv,rab)`: `nSolve(sum((inv-rab)*(1+tmes)^(-meses))=0,tmes=0.01,-0.5,1)`, anualizada em %. `tmes` local sem valor, como na regra validada. Sem solução, o texto do `nSolve` faz a anualização dar erro; o Lua trata na etapa 2.
- `iv_ipr(inv,tc)`: Σ inv × (1+TCm)^(1−k), com TC em % ao ano.
- Nomes conferidos no `reference-guide/INDEX.md`: `fmin` é verbete (`fMin()`), trocado por `minfut`; os demais não são verbetes. Verbetes usados conferidos: `cumulativeSum()` (p. 46), `min()` (p. 119), `mid()` (p. 118), `max()` (p. 116).
- Esperados do teste rápido gerados por simulação do mesmo algoritmo (Python, fora do projeto).

Resultados informados pelo usuário — Student Software (colagem em `pcc3412`, salvar, Refresh Libraries; chamadas em outro documento): "tudo bateu com o que esperávamos".
- T1: as três colunas, TIR 583,7003, IPronto 700 e TRR 476,9166.
- T3: as três colunas, somas 16501 e −21785, TIR 24,6639; com TC 5,8612, IPronto 16269,3135 e TRR 21,5569; com TC 6,2231, IPronto 16255,8080 e TRR 21,6244.
- `nSolve` dentro de `Func` de biblioteca, com variável `Local` sem valor e intervalo com limite negativo (−0,5 a 1): achou a raiz. **Candidato a regra.**
- `cumulativeSum`, `min(mid(lista,k))` e `augment({x},newList(n))` como argumento de chamada à biblioteca: funcionaram. **Candidato a regra.**

Resultados — aparelho: não testado.

Hipóteses ainda não testadas:
- Caminho sem solução do `nSolve` (nenhum teste caiu nele).
- Chamadas pelo Lua com negativos como `(0-x)` (etapa 2).
- Tempo dos `nSolve` no aparelho.

Pendências:
- Etapa 2 (script Lua) e etapa 3 (bateria de testes) do Bloco 5.
- Teste no aparelho.

Commit: "Bloco 5: funcoes TI-Basic" (hash no `git log`; o registro entra no próprio commit).

## 2026-12-01 — Bloco 5, etapa 2: script Lua

Arquivos:
- criado `01_claude_code/02_scripts_lua/05_bloco_investimento_retorno/05_bloco_investimento_retorno.lua` (1.021 linhas, ASCII, conferido pelo hook).

Decisões (aprovadas pelo usuário antes de programar):
- Telas: "Bloco 5 - Entradas" (Origem e TC %; Movim., só na origem 3; Limite e Solucao, esta só com limite > 0; Fonte %, só com solução 1 ou 2), "Resultado" e "Limite" (só com limite > 0). Padrões: Limite "(sem)" = 0; Solucao "(0)".
- Tela Resultado com a TIR numa caixa de contorno ciano, em negrito 10 (pedido do usuário: confere os quadros 2 e 3 na prova). IPronto na tela arredondado para inteiro, como na p. 113 (pedido do usuário); `iv_ipronto` e `iv_valores` com todas as casas.
- Validações na ordem da proposta (15); na primeira falha, nada é gravado e o foco vai ao campo. As de investimento, retorno, adicional e `nSolve` vêm depois das chamadas ao `iv_col`, antes de gravar.
- Negativos ao `math.eval` como `(0-x)`; zero como `0` (evita "-0"). Valor digitado: `tonumber`, com U+2212 trocado por "-"; `math.eval` só para expressão.
- Chamadas à biblioteca: 3 `iv_col`, `iv_tir`, `iv_ipr` e `iv_tir` da TRR; com solução, mais 2 `iv_tir`.
- `iv_fluxo_ir`, `iv_ip_ret`, colunas do quadro do limite e soluções calculadas no Lua. Pagamento à fonte = mín(Rk, teto(saldo)), teto com folga de 1e-9; rm com o operador `^` do Lua.
- TIR da fonte ou da empresa sem solução: grava 0, mostra "nao encontrada" e faixa laranja (decisão do usuário). Saldo da fonte não pago: grava, com faixa laranja.
- Faixa laranja com a cor `aviso` (0xFFB86C; 255, 184, 108) de `01_cores_dracula.md`, linha 12.
- `iv_rotulos` e `iv_valores` sempre com 14 linhas (decisão do usuário).
- Documento `bloco_05.tns`, cópia de `bloco_04.tns`; no problema 1, depois das páginas do Bloco 4: script, planilha "IR" (A a J) e planilha "limite" (A a H).

Resultados informados pelo usuário — Student Software:
- Set Script sem erro.
- T3 (origem 3, TC 5,8612): tela Resultado igual ao esperado (TIR 24.66, 16501, −21785, 5284, IPronto 16269, TRR 21.56); página "IR", colunas D a J iguais ao esperado.
- T4a (origem 3, TC 0, limite 5300, solução 1, fonte 20): tela Resultado (TIR 27.07) e tela Limite (5300, 5348, 5861, 7211, TIR 20.02 e 29.74) iguais ao esperado; página "limite" igual ao esperado, encolhendo de 19 para 16 linhas.
- Lista com negativos escritos como `(0-x)` mandada ao `math.eval` (`pcc3412\iv_col`): calculada sem erro. **Candidato a regra.**
- Operador `^` do Lua (cálculo de rm): funcionou (5861 no T4a). **Candidato a regra.**

Resultados — aparelho: não testado.

Hipóteses ainda não testadas:
- Origens 1 e 2 (leitura de `fp_total_base`, `ci_soma` e `cv_rec_liq`), solução 2, faixas vermelha e laranja, validações: na bateria (etapa 3).
- Tecla [(-)] do aparelho (U+2212) e tempo das chamadas no aparelho.

Pendências:
- Etapa 3 (bateria de testes) do Bloco 5.
- Teste no aparelho.

Commit: "Bloco 5: script Lua" (hash no `git log`; o registro entra no próprio commit).

## 2026-12-01 — Bloco 5: estrutura do bloco no git

Arquivos:
- adicionado ao git, sem alteração, `01_claude_code/00_estrutura_blocos/05_bloco_investimento_retorno.md` (escrito pelo usuário), a pedido do usuário.

Decisões:
- Os desvios aprovados nas etapas 1 e 2 (`iv_tir` e `iv_ipr` no lugar de `iv_taxas`, intervalo −0,5 a 1, `iv_meses`, `iv_rotulos`, `iv_valores`, colunas "<aux>" positivas, ordem da página "IR") continuam registrados nas entradas do Bloco 5; a estrutura não foi editada.

Hipóteses ainda não testadas:
- Nenhuma nova.

Pendências:
- Etapa 3 (bateria de testes) do Bloco 5, adiada pelo usuário.

Commit: "Bloco 5: estrutura do bloco" (hash no `git log`; o registro entra no próprio commit).

## 2026-12-01 — Bloco 2: manual de uso

Arquivos:
- criado `01_claude_code/02_scripts_lua/02_bloco_contas_implantacao/02_bloco_contas_implantacao_manual.txt`.

Decisões:
- Autorização do usuário, só nesta tarefa, para criar um arquivo de explicação, apesar da regra do CLAUDE.md.
- Texto em ASCII puro (conferido com grep e `file`), para colar também numa página Notes da calculadora.
- O manual descreve o código atual (`.lua` e `.tib`), não a estrutura. Divergências avisadas no chat: TOTAL e % em colunas (I, J, K), não em linhas; Arred. vazio dá erro (o padrão `1,1,1` já vem no campo); validações extras de modo e arredondamento; percentuais como fração de 1.
- Documento e N tirados de entradas anteriores deste registro: Bloco 2 no problema 1 de `bloco_02.tns` e das cópias `bloco_03`, `bloco_04` e `bloco_05.tns`; N até o último mês do ciclo (Caso 6: N = 19).
- Conferência rápida com o T1 da bateria (Caso 6, Resolução Completa, p. 98), mais um teste de erro de percentual.
- A seção 8 do pedido chegou cortada ("os erros"); escrita com os erros mais prováveis de digitação e de N.

Hipóteses ainda não testadas:
- Teclas e layout no aparelho, marcados como hipótese no manual.
- Colagem do manual numa página Notes.

Pendências:
- Usuário: revisar o manual e, se quiser, completar a seção 8.

Commit: "Bloco 2: manual de uso" (hash no `git log`; o registro entra no próprio commit).

## 2026-12-01 — Bloco 1 (parâmetros de atratividade): manual de uso

Arquivos:
- criado `01_claude_code/02_scripts_lua/01_bloco_parametros_atratividade/01_bloco_parametros_atratividade_manual.txt`.

Decisões:
- Autorização do usuário, só nesta tarefa, para criar um arquivo de explicação, apesar da regra do CLAUDE.md.
- Texto em ASCII puro (conferido com grep e `file`), para colar também numa página Notes da calculadora.
- O manual descreve o código atual (`.lua` e `.tib`). Sem divergência de comportamento entre código e estrutura. Diferenças avisadas no chat: rótulos `pa_rot_ref` e `pa_rot_tat` fora da estrutura (aprovados na etapa 2); na origem 2, `pa_mult_ref` = 1 e `pa_ipca_ref` = inflação adiante são gravados; validações extras (m > 0, 0 ≤ p < 100, método 0 a 3); no T5 da estrutura, a tat efetiva está como 17,29, e a fórmula dá 17,2845 (17,28 na tela).
- Linhas do quadro conferidas nas páginas 78, 112 e 123 da Resolução Completa, abertas como imagem.
- Bloco 1 sozinho no problema 1 de `bloco_01.tns`, sem N e sem depender de outro bloco; a ef liq vai digitada no Bloco 5, que está em outro documento.
- Conferência rápida com o T1 da bateria (Caso 6, p. 112), mais um teste de erro de origem.
- A seção 8 do pedido chegou cortada ("os erros"); escrita com os erros mais prováveis de digitação, origem, base e p.

Hipóteses ainda não testadas:
- Teclas e layout no aparelho, marcados como hipótese no manual.
- Colagem do manual numa página Notes.

Pendências:
- Usuário: revisar o manual e, se quiser, completar a seção 8.

Commit: "Bloco 1: manual de uso" (hash no `git log`; o registro entra no próprio commit).

## 2026-12-01 — Bloco 3: manual de uso

Arquivos:
- criado `01_claude_code/02_scripts_lua/03_bloco_financiamento_producao/03_bloco_financiamento_producao_manual.txt` (389 linhas).

Decisões:
- Autorização do usuário, só nesta tarefa, para criar um arquivo de explicação, apesar da regra do CLAUDE.md.
- Texto em ASCII puro, sem tabulações (conferido com grep e `file`), para colar também numa página Notes da calculadora.
- O manual descreve o código atual (`.lua` e `.tib`). Divergências com a estrutura avisadas no chat: contrato opcional (vazio grava "-"; preenchido, inteiro de 0 a N); validações extras (`ci_soma` com N elementos, taxas > −100, arredondamentos, Conv. 0 ou 1, dados do item no Bloco 2); `fp_rotulos` fora da estrutura; TOTAL e % nas colunas J a L, não em linhas; somas feitas no Lua, não pelo `math.eval`.
- Documento tirado de entradas anteriores deste registro: Bloco 3 no problema 1 de `bloco_03.tns` e das cópias `bloco_04.tns` e `bloco_05.tns`; N do Bloco 2 até o pagamento do saldo devedor (Caso 6: N = 19).
- Conferência rápida com o T1 da bateria (Caso 4, Resolução Completa, p. 68), mais um teste de erro do mês do pagamento.
- Arredondamento para cima de TR e juros e conversão truncada descritos como regra deduzida dos valores oficiais, como na estrutura.
- A seção 8 do pedido chegou cortada ("os erros"); escrita com os erros mais prováveis de digitação, N, origem, modo e moeda.

Hipóteses ainda não testadas:
- Teclas, tempo do Enter e layout no aparelho, marcados como hipótese no manual.
- Mensagem "Calcule o Bloco 2 antes" sem nenhum Bloco 2 calculado (retorno do `var.recall` para variável inexistente).
- Colagem do manual numa página Notes.

Pendências:
- Usuário: revisar o manual e, se quiser, completar a seção 8.

Commit: "Bloco 3: manual de uso" (hash no `git log`; o registro entra no próprio commit).

## 2026-12-01 — Bloco 4: manual de uso

Arquivos:
- criado `01_claude_code/02_scripts_lua/04_bloco_receitas_vendas/04_bloco_receitas_vendas_manual.txt` (461 linhas).

Decisões:
- Autorização do usuário, só nesta tarefa, para criar um arquivo de explicação, apesar da regra do CLAUDE.md.
- Texto em ASCII puro, sem tabulações (conferido com grep e `file`), para colar também numa página Notes da calculadora.
- O manual descreve o código atual (`.lua` e `.tib`). Divergências e acréscimos em relação à estrutura avisados no chat: TOTAL e % nas colunas K a M da página "quadro", não em linhas; listas fora da estrutura (`cv_q_*`, `cv_rotulos`); validações extras (Bloco 2 calculado, percentuais em decimal, arredondamento, Preco tot. e Unid. opcionais); no modo 2, `cv_receita`, `cv_fluxo` e `cv_imp_col` zerados.
- Exemplos conferidos nas páginas: Caso 6 (Lista Completa, p. 29; Resolução Completa, p. 103), Caso 4 (Lista Completa, p. 15), Prova 2 de 2021 (p. 2, 4, 5 e 8) e Prova Substitutiva de 2021 (p. 6).
- Colunas da página "quadro" ligadas às colunas do Caso 6 e do quadro 3 de 2021. A coluna "unidades vendidas" não é calculada.
- Página "detalhe" descrita como ainda não montada; as listas dela são lidas na Calculator.
- Conferência rápida com o T2 da bateria (Prova 2 de 2021, item a), com um Bloco 2 qualquer de N = 18 (o Bloco 4 só lê `ci_qtd_periodos` e `ci_meses`), mais o teste de erro de Impostos `4`.
- A seção 8 do pedido chegou cortada ("os erros"); escrita com os erros mais prováveis de digitação, N, base das contas, arredondamento e forma 3.

Hipóteses ainda não testadas:
- Teclas, tempo do Enter e layout no aparelho, marcados como hipótese no manual.
- Bateria do Bloco 4 ainda não rodada (salvo o T1 da etapa 2), inclusive o T2 usado na conferência rápida.
- Colagem do manual numa página Notes.

Pendências:
- Usuário: revisar o manual e, se quiser, completar a seção 8.

Commit: "Bloco 4: manual de uso" (hash no `git log`; o registro entra no próprio commit).
