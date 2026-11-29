# PCC 3412 – Real Estate: Análise de Investimentos (Poli-USP)

Pasta de estudo da disciplina e de construção de material de apoio para a
calculadora TI-Nspire CX II CAS. A prova é presencial e o usuário pode levar
a calculadora com programas criados por ele.

## Pastas

| Pasta | Conteúdo | Acesso |
|---|---|---|
| `00_documentacao_calculadora/md/` | 7 manuais da TI em markdown, com índices | leitura |
| `00_documentacao_calculadora/pdf/` | os mesmos manuais em PDF | leitura |
| `01_claude_code/` | área de trabalho do Claude Code | leitura e escrita |
| `02_arquivos_calculadora/` | arquivos `.tns` criados pelo usuário | leitura |
| `03_materiais_de_aula/` | slides, lista de casos e resolução oficial | leitura |
| `04_provas_antigas/` | provas de anos anteriores | leitura |

- Crie e altere arquivos somente em `01_claude_code/`. As outras pastas, este
  arquivo e `.claude/` estão bloqueados em `.claude/settings.json`. Se a tarefa
  exigir mudar algo ali, pare e peça ao usuário.
- Não crie arquivos nem pastas na raiz.
- Arquivos `.tns` são binários: você não consegue ler. O usuário cria os
  programas no TI-Nspire CX Student Software (macOS) e transfere para a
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
- Diga sempre se a instrução vale para a calculadora física ou para o software
  no computador (macOS: use os atalhos de Mac).
- Em comandos e funções, explique cada argumento (o que é, obrigatório ou
  opcional, unidade ou formato, convenção de sinal) e mostre a linha pronta
  para digitar.

## Como trabalhar

- Responda em português. Sem emojis, analogias ou brincadeiras.
- Faça só o que foi pedido. Código simples, sem funcionalidades extras.
- Não crie arquivos markdown de explicação: explique na própria resposta.
- Explique o que fez e por que fez daquela forma.