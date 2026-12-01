# PCC 3412 – Real Estate: Análise de Investimentos (Poli-USP)

Pasta de estudo da disciplina e de construção de material de apoio para a
calculadora TI-Nspire CX II CAS. A prova é presencial e o usuário pode levar
a calculadora com programas criados por ele.

## Pastas

| Pasta | Conteúdo | Acesso |
|---|---|---|
| `00_documentacao_calculadora/md/` | 7 manuais da TI em markdown, com índices | leitura |
| `00_documentacao_calculadora/pdf/` | os mesmos manuais em PDF | leitura |
| `01_claude_code/00_estrutura_blocos/` | estrutura de cada bloco (entradas, variáveis, cálculo, testes) | leitura |
| `01_claude_code/01_specs_lua/` | especificações do Lua (cores) | leitura |
| `01_claude_code/02_scripts_lua/` | códigos gerados, numa subpasta por bloco (`<bloco>/`): TI-Basic (`.tib`), Lua (`.lua`) e testes (`_testes.md`) | leitura e escrita |
| `01_claude_code/03_registro/` | registro do trabalho (`registro.md`) | leitura e escrita |
| `02_arquivos_calculadora/` | arquivos `.tns` criados pelo usuário | leitura |
| `03_materiais_de_aula/` | slides, lista de casos e resolução oficial | leitura |
| `04_provas_antigas/` | provas de anos anteriores | leitura |

- Crie e altere arquivos somente em `01_claude_code/02_scripts_lua/` e
  `01_claude_code/03_registro/`. As outras pastas, este arquivo e `.claude/`
  são só de leitura. Se a tarefa exigir mudar algo ali, pare e peça ao
  usuário.
- Não crie arquivos nem pastas na raiz.
- Arquivos `.tns` são binários: você não consegue ler. O usuário cria os
  documentos no TI-Nspire CX Student Software (macOS) e transfere para a
  calculadora. Todo teste é feito por ele, no software ou no aparelho.

## Materiais da disciplina (`03_materiais_de_aula/`)

- `PCC_3412_Slides_Aulas_Teoricas.pdf`: referência principal de conceitos,
  nomenclatura e metodologia. Número impresso no slide = página do PDF − 1.
- `PCC_3412_Lista_de_Casos_Completa.pdf`: enunciados dos Casos 1 a 7.
- `PCC_3412_Resolucao_Lista_de_Casos_Completa.pdf`: resolução oficial.
- Os arquivos `_Prova_1` (Casos 1 a 3) e `_Prova_2` (Casos 4 a 7) são recortes
  dos completos. Cite páginas sempre pelos arquivos completos.
- O texto extraído do PDF da resolução tem colunas embaralhadas e camadas de
  texto antigas. Número duvidoso se confere olhando a página do PDF.
- Há divergências entre enunciado e resolução em alguns casos. Ao encontrar
  uma, mostre as duas versões e pergunte ao usuário qual seguir.

## Provas antigas (`04_provas_antigas/`)

- `PCC_3412_Prova_1_2019_2.pdf`: presencial, digitalizada, em branco. É o
  formato da prova que o usuário vai fazer.
- `PCC_3412_Prova_2_2021_2.pdf` e `PCC_3412_Prova_Substitutiva_2021_2.pdf`:
  provas online (Word e Excel). A Prova 2 tem respostas parciais de um aluno:
  não é gabarito.

## Regras de conteúdo

- Baseie tudo nos materiais da disciplina. Não invente conceitos, fórmulas,
  indicadores ou métodos. Cite material, caso ou slide, e página.
- Use a nomenclatura da disciplina (RES, INV, RES/INV, contas da implantação e
  comerciais, contas de gestão, custos do financiamento, receita de vendas
  depois de impostos, ambiente do empreendimento, hierarquização das
  oportunidades de investimento [OI]). Não troque por termos de livros de
  finanças ou do mercado.
- Diga sempre em que moeda está cada valor ou taxa: nominal (reais correntes
  da data) ou moeda da base (poder de compra da data-base), e se a taxa inclui
  a inflação.
- As funções `nom()` e `eff()` da TI convertem taxa nominal com capitalização
  em taxa efetiva anual. Não são a conversão nominal × efetiva (inflação) da
  disciplina.
- Se algo não estiver nos materiais ou estiver ambíguo, diga e pergunte. Não
  preencha lacunas com suposição.

## Calculadora e software

- Antes de afirmar como a calculadora ou o Student Software se comportam, ou
  de escrever código para eles, use a skill `consultar-docs-ti`.
- Fonte principal: `00_documentacao_calculadora/md/`. Fonte secundária: os PDFs
  em `00_documentacao_calculadora/pdf/`, quando o markdown estiver incompleto
  ou pouco claro. O que não estiver nos manuais é hipótese: diga isso.
- Comportamento já confirmado no software ou no aparelho está em
  `.claude/rules/` e vale mais que o manual.
- Diga sempre se a instrução vale para a calculadora física ou para o software
  no computador (macOS: use os atalhos de Mac).
- Em comandos e funções, explique cada argumento (o que é, obrigatório ou
  opcional, unidade ou formato, convenção de sinal) e mostre a linha pronta
  para digitar.

## Desenvolvimento dos blocos

Cada bloco tem a sua estrutura em `01_claude_code/00_estrutura_blocos/`. Ela
define entradas, variáveis, funções, cálculo, validações e casos de teste.
Siga a estrutura; se algo faltar ou estiver ambíguo, pergunte antes de
programar.

### Arquitetura

- Lua: tela de entrada, validações, mensagens e gravação das variáveis com
  `var.store`.
- TI-Basic: as contas, em funções da biblioteca `pcc3412`, chamadas pelo Lua
  com `math.eval("pcc3412\\nome(...)")`.
- Lists & Spreadsheet: exibição do quadro final, com colunas ligadas às listas
  gravadas pelo Lua.
- Lua, planilha e variáveis ficam no mesmo problema do documento.

### Arquivos gerados

- Salve em `01_claude_code/02_scripts_lua/<bloco>/`, com o nome do arquivo de
  estrutura do bloco (pasta e arquivos). Exemplo, para
  `02_bloco_contas_implantacao.md`, na pasta
  `01_claude_code/02_scripts_lua/02_bloco_contas_implantacao/`:
  - `02_bloco_contas_implantacao.tib`: funções TI-Basic, em linhas de colagem;
  - `02_bloco_contas_implantacao.lua`: script Lua;
  - `02_bloco_contas_implantacao_testes.md`: bateria de testes.
- O arquivo de testes e o registro são as únicas exceções à regra de não criar
  markdown.
- Depois de salvar, mostre o conteúdo no chat. O usuário copia do arquivo.

### Ordem de trabalho, um bloco por vez

Espere o usuário confirmar cada etapa antes de seguir para a próxima.

1. Funções TI-Basic: gere o `.tib` e mostre o passo a passo para criar o
   documento de biblioteca `pcc3412`, colar as linhas, salvar em MyLib e
   atualizar as bibliotecas.
2. Script Lua: gere o `.lua` e mostre o passo a passo para inserir o script e
   montar a planilha ligada às listas.
3. Bateria de testes: gere o `_testes.md`, com um cartão por caso de teste da
   estrutura do bloco: o que digitar em cada campo e o resultado esperado em
   cada coluna e linha.

### Regras de código

- Nomes: os da estrutura do bloco, com as regras de `.claude/rules/tibasic.md`
  (seção "Nomes").
- Cores, fonte ASCII e desenho do Lua: `.claude/rules/lua.md`.
- Grave `.tib` e `.lua` com Write ou Edit, não pelo Bash: o hook
  `.claude/hooks/conferir_fonte.py` confere cada gravação. Corrija o que ele
  apontar antes de mostrar o arquivo ao usuário.
- Código simples: só o que a estrutura do bloco pede.

## Registro do trabalho

- Mantenha `01_claude_code/03_registro/registro.md`. Ao fim de cada etapa,
  acrescente uma entrada no fim do arquivo; nunca apague nem reescreva
  entradas anteriores.
- Cada entrada tem: data, bloco e etapa; arquivos criados ou alterados;
  decisões e o motivo; hipóteses ainda não testadas; resultados dos testes
  informados pelo usuário (dizendo se foi no Student Software ou no
  aparelho); pendências; mensagem do commit. O hash não cabe, porque o
  registro entra no próprio commit: ele fica no `git log`.
- Registre só fatos e decisões, em frases curtas. Não repita o código.
- Resultados confirmados que deveriam virar regra em `.claude/rules/` vão
  marcados como "candidato a regra", para o usuário atualizar as regras.
- O registro entra no mesmo commit da etapa.
- Um hook (`.claude/hooks/exigir_registro.py`) bloqueia o `git commit` sem o
  registro preparado ou com entrada anterior alterada. Rode o `git add` num
  comando separado, antes do commit. Se o commit for bloqueado, corrija o
  registro; não contorne o hook.

## Git

- Ao fim de cada etapa (funções, script, testes), faça commit e push para
  `origin main`, para que o andamento possa ser conferido no GitHub.
- Antes de cada commit e de cada push, peça a aprovação do usuário, mostrando
  os arquivos incluídos e a mensagem do commit.
- Inclua só os arquivos que você criou ou alterou em
  `01_claude_code/02_scripts_lua/` e `01_claude_code/03_registro/`, com
  `git add` e o caminho de cada arquivo. Nunca use `git add -A` nem
  `git add .`: o usuário pode ter alterações próprias ainda não commitadas.
- Mensagem do commit em português, dizendo o bloco e a etapa. Exemplo:
  `Bloco 2: funcoes TI-Basic`.

## Como trabalhar

- Responda em português. Sem emojis, analogias ou brincadeiras.
- Faça só o que foi pedido. Código simples, sem funcionalidades extras.
- Não crie arquivos markdown de explicação: explique na própria resposta.
- Explique o que fez e por que fez daquela forma.