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
