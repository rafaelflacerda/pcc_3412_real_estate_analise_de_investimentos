# Regras TI-Basic (TI-Nspire CX II CAS)

Tudo aqui veio de erros reais ou de testes confirmados no projeto anterior (novembro de 2026), salvo onde indicado.

## Nomes

- Nunca use nomes de comandos ou funções do sistema. Dois já causaram erro: `lim` (abreviação de limite) e `d` (derivada). Os sintomas são "Syntax" ou "Missing )" no lugar errado.
- Variáveis locais em funções longas: nomes descritivos de 4 ou mais letras.
- Nomes: no máximo 16 caracteres (objeto de biblioteca: 15), começam com letra e sem acentos. Maiúsculas e minúsculas são o mesmo nome.
- `_` só no meio do nome: no início indica unidade (CAS) e no fim indica número complexo (Student Software Guidebook, p. 120). `_` no meio do nome, inclusive mais de um `_` no mesmo nome (`tst_total_1`, `tst_dobra_1`), funciona na Calculator, numa coluna de Lists & Spreadsheet ligada a uma lista, num objeto `LibPub` chamado como `pcc3412\nome(...)` e no Lua (`var.store` e `var.recall`). Validado no Student Software em 2026-11-30 (teste de pendências); falta o aparelho.
- Antes de adotar um nome novo, procure-o em `00_documentacao_calculadora/md/reference-guide/INDEX.md` (índice de verbetes do Reference Guide). Também são reservados, embora não saiam do índice: `lim`, `d` e `pi`. Se existir, troque.

## Formato de colagem

- O arquivo `01_claude_code/02_scripts_lua/<bloco>/<bloco>.tib` contém só linhas de colagem: uma definição por linha, na ordem de colagem (primeiro as funções que são chamadas por outras). Sem cabeçalho nem comentários no arquivo; a explicação vai no chat.
- Uma definição por linha, comandos separados por `:`, sem quebra de linha interna.
- Sem comentários `©`: um comentário vai até o fim da linha e engole o resto do programa.
- Sem `:` dentro de strings (troque por " -"). Strings sem acentos.
- Blocos em linha:
  - `If c Then:...:Else:...:EndIf`
  - `If` dentro de `If`, em linha (`If a Then:...:If b Then:...:EndIf:EndIf`), dentro de `Func`: validado no Student Software em 2026-12-01 (Bloco 3, `fp_col`); falta o aparelho.
  - `While c:...:EndWhile`
  - `For i,1,n:...:EndFor` (sintaxe do Reference Guide, verbete For, p. 78). Em linha, dentro de `Func`, validado no Student Software em 2026-12-01 (Bloco 2, `ci_dist`); falta o aparelho.
  - `Func:Local a,b:...:Return x:EndFunc`
  - `Prgm:Local ...:...:EndPrgm`
- Atribuição com `:=`. Os símbolos `≥ ≤ ≠ π` colam bem (validado).
- Prefira os atalhos em ASCII `>=`, `<=`, `/=` e `pi` (Reference Guide, p. 259). Validados na colagem no Student Software em 2026-11-23; falta o aparelho.
- Colar uma linha copiada de um arquivo de texto na linha de entrada da Calculator foi validado no Student Software em 2026-11-23; falta o aparelho. Colar várias linhas de uma vez não foi testado: oriente o usuário a copiar e colar uma linha por vez.
- A maior linha já colada com sucesso tem 3.325 caracteres. Acima de 4.000 caracteres, avise e proponha dividir a função.
- `-lista` (sinal negativo digitado como hífen) colado sem erro. Validado no Student Software em 2026-12-01 (Bloco 2, `ci_dist`); falta o aparelho.
- Sinal negativo antes de uma chamada à biblioteca (`tst_lib:=-pcc3412\ci_dist(...)`) colado sem erro: devolve a lista com o sinal trocado. Validado no Student Software em 2026-12-01 (Bloco 3); falta o aparelho.

## Semântica

- Funções (`Func`) devolvem valor e podem ser usadas na Calculator, em planilhas, em Notes e pelo Lua (`math.eval`). Não podem usar `Request`, `RequestStr` nem `Text`, e não podem guardar valores em variáveis globais.
- Programas (`Prgm`) podem usar `Request`, `Text` e `Disp` e guardar valores globais, mas não devolvem valor.
- Toda variável local precisa receber um valor antes de ser usada.
- Dentro da biblioteca, um objeto chama outro pelo nome curto (validado).
- `nSolve(eq, var=chute, inf, sup)` com variável local funciona (validado). Cada chamada custa tempo no aparelho: não recalcule a mesma coisa mais de uma vez.
- `approx(List1)` devolve a lista em decimais (Reference Guide, p. 17). Validado no Student Software em 2026-11-24; falta o aparelho.
- `iPart()` trunca em direção ao zero: `iPart(-1.234)` = −1 (Reference Guide, p. 99); em `fp_col`, −12105.533 virou −12105. Para truncar valor negativo, use `iPart`, não `floor` (que daria −12106). Validado no Student Software em 2026-12-01 (Bloco 3); falta o aparelho.
- A maior `Func` já colada com sucesso tinha 51 variáveis locais num único `Local` (Student Software, 2026-11-24; falta o aparelho).
- Uma função de biblioteca que devolve lista, usada na célula de fórmula de uma coluna de Lists & Spreadsheet (`=biblioteca\funcao(...)`), preenche a coluna com os elementos da lista. Validado no Student Software em 2026-11-24 (36 linhas); falta o aparelho.
- `seq()` com variável `Local` dentro de `Func`, e `when()` dentro de `seq()`, funcionam. Validado no Student Software em 2026-12-01 (Bloco 2, `ci_dist`); falta o aparelho.
- `{}` (lista vazia) é aceito como argumento de função de biblioteca. Validado no Student Software em 2026-12-01 (Bloco 2); falta o aparelho.
- Uma lista devolvida por função de biblioteca pode ser guardada com `:=` numa variável e indexada (`tst_ref[3]`) como argumento de outra chamada à biblioteca. Validado no Student Software em 2026-12-01 (Bloco 1); falta o aparelho.

## Biblioteca `pcc3412`

- Documento `pcc3412.tns`, salvo na pasta MyLib (Mac: `Documents/TI-Nspire/MyLib`). As funções ficam no primeiro problema, definidas com `Define LibPub`. Depois de salvar: Refresh Libraries (Student Software Guidebook, p. 437–439).
- Chamada de fora da biblioteca: `pcc3412\nome(...)`. No aparelho, a `\` sai com [shift] e depois [÷] (p. 439). Outras teclas (Handheld Guidebook, p. 16, conferido no PDF; ainda não usadas no aparelho): `_` = [ctrl] e espaço; `→` = [ctrl] e [var]; `{ }` = [ctrl] e [)].
- Uma função `LibPub` da `pcc3412` chamada pelo Lua com `math.eval("pcc3412\\nome(...)")` devolve o resultado ao Lua (`tst_dobra_1(k)` devolveu 2k). Validado no Student Software em 2026-11-30; falta o aparelho.
- No Student Software, colar o `Define LibPub` na Calculator mostra "Done", e os objetos públicos aparecem em Documents Toolbox > Utilities > seção Libraries (figura da p. 93). Validado em 2026-11-30.

## Testes

- Não há emulador confiável da CX II no Mac (o Firebird não roda o sistema da CX II sem um dump completo do aparelho). Todo teste final é feito pelo usuário, no Student Software ou no aparelho, a partir da bateria de testes do bloco.
- Testes avulsos, fora dos blocos, usam nomes com prefixo `tst_`, para não ocupar os nomes dos blocos.