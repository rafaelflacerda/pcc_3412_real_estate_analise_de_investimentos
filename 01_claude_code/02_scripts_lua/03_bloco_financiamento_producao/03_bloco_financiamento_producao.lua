platform.apiLevel = '2.0'

-- Bloco 3: fluxo de caixa do financiamento a producao
-- Telas: Liberacoes, Taxas e pagamento, Resultado.
-- Enter valida, le o Bloco 2 (ci_*), chama pcc3412\ci_dist e pcc3412\fp_col
-- e grava as listas fp_*. Campo vazio vale o padrao mostrado entre parenteses.

local COR = {
  fundo = {40, 42, 54},
  foco = {53, 55, 71},
  selecao = {68, 71, 90},
  texto = {248, 248, 242},
  rotulo = {189, 147, 249},
  destaque = {139, 233, 253},
  ok = {80, 250, 123},
  falha = {255, 85, 85},
  ajuda = {98, 114, 164},
  contorno = {68, 71, 90},
  barraTexto = {139, 233, 253},
}

-- distancia do topo do texto ate a base, por tamanho (.claude/rules/lua.md)
local RECUO = {[7] = 10, [9] = 13, [10] = 15}
local recuo = 13

local TOTALTELAS = 3
local TITULOS = {"Bloco 3 - Liberacoes", "Taxas e pagamento", "Resultado"}
local ROT_TOT = {"Liberacoes", "Juros", "Pagamento", "Mov. nominal", "Mov. base", "Implant. + financ."}
local ROTULOS = {"liberacoes", "juros", "pagamento", "mov nominal", "mov base", "implant + financ"}
local LEGENDA = "Liberacoes a mov. nominal: R$ mil nominais; demais: moeda da base"

-- campos digitados (texto); vazio = padrao
local val = {
  valor = "", contrato = "", origem = "", meses = "", item = "", defas = "", modo = "", param = "",
  arrlib = "", tr = "", juros = "", ipca = "", pag = "", arrconta = "", conv = "",
}

local tela = 1
local campo = 1
local substituir = true
local msg = nil
local resultado = nil

-- desenho ------------------------------------------------------------

local function cor(gc, c)
  gc:setColorRGB(c[1], c[2], c[3])
end

local function fonte(gc, estilo, tam)
  gc:setFont("sansserif", estilo, tam)
  recuo = RECUO[tam]
end

local function texto(gc, s, x, yb)
  gc:drawString(s, x, yb - recuo, "top")
end

local function caixa(gc, x, y, larg, alt, borda, miolo)
  cor(gc, borda)
  gc:fillRect(x, y, larg, alt)
  cor(gc, miolo)
  gc:fillRect(x + 1, y + 1, larg - 2, alt - 2)
end

-- corta o texto para caber em larg; doFim mostra o final do texto
local function cortar(gc, s, larg, doFim)
  if gc:getStringWidth(s) <= larg then
    return s
  end
  while string.len(s) > 0 and gc:getStringWidth(".." .. s) > larg do
    if doFim then
      s = string.sub(s, 2)
    else
      s = string.sub(s, 1, -2)
    end
  end
  if doFim then
    return ".." .. s
  end
  return s .. ".."
end

-- quebra o texto em linhas de largura larg, letra a letra
local function quebrar(gc, s, larg)
  local partes = {}
  local atual = ""
  for k = 1, string.len(s) do
    local ch = string.sub(s, k, k)
    if gc:getStringWidth(atual .. ch) > larg then
      partes[#partes + 1] = atual
      atual = ch
    else
      atual = atual .. ch
    end
  end
  partes[#partes + 1] = atual
  return partes
end

local function fmt(x)
  return string.format("%.10g", x)
end

-- duas casas, empate para cima; 1e-9 cobre 10.624999... vindo da conversao
local function duas(x)
  return string.format("%.2f", math.floor(x * 100 + 0.5 + 1e-9) / 100)
end

-- inteiro sem casas; com decimais (conversao exata), duas casas
local function numTela(x)
  if x == math.floor(x) then
    return fmt(x)
  end
  return duas(x)
end

-- telas e campos -------------------------------------------------------

local function linhaY(r)
  return 26 + (r - 1) * 22
end

local function origemDois()
  return tonumber(val.origem) == 2
end

local function rotuloParam()
  local m = tonumber(val.modo)
  if m == 2 then
    return "Percent."
  end
  if m == 3 then
    return "Valores"
  end
  return "Param."
end

-- cada campo: chave em val, rotulo e sua posicao x, padrao, ajuda, posicao e largura (nil = ate a borda)
local function camposTela1()
  local lista = {}
  local r = 0
  local function add(k, rot, pad, ajuda)
    r = r + 1
    lista[#lista + 1] = {k = k, rot = rot, rx = 6, pad = pad, ajuda = ajuda, x = 74, y = linhaY(r)}
  end
  add("valor", "Valor", nil, "valor do financiamento, R$ mil nominais")
  add("contrato", "Contrato", "(opcional)", "mes do contrato, informativo; vazio aceito")
  add("origem", "Origem", nil, "1 informar os meses; 2 copiar os meses de um item do Bloco 2")
  if origemDois() then
    r = r + 1
    lista[#lista + 1] = {k = "item", rot = "Item", rx = 6, ajuda = "item do Bloco 2, inteiro de 1 a ci_qtd_itens", x = 74, y = linhaY(r), w = 56}
    lista[#lista + 1] = {k = "defas", rot = "Defas.", rx = 138, ajuda = "defasagem em meses, inteiro >= 0", x = 180, y = linhaY(r)}
  else
    add("meses", "Meses", nil, "meses separados por virgula, ex. 5,6,7")
  end
  add("modo", "Modo", nil, "1 igual, 2 percentual, 3 valores, 4 mesma distribuicao do item")
  add("param", rotuloParam(), nil, "um por mes, separados por virgula; so nos modos 2 e 3")
  return lista
end

local function camposTela2()
  local lista = {}
  local r = 0
  local function add(k, rot, pad, ajuda)
    r = r + 1
    lista[#lista + 1] = {k = k, rot = rot, rx = 6, pad = pad, ajuda = ajuda, x = 74, y = linhaY(r)}
  end
  add("arrlib", "Arred. lib", "(1,1,1)", "metodo(0 exato,1 cima,2 baixo,3 prox),multiplo,ajuste(1/0)")
  add("tr", "TR (%)", nil, "TR, % ao ano (ex. 2.5)")
  add("juros", "Juros (%)", nil, "juros, % ao ano equivalente (ex. 12)")
  add("ipca", "Ipca (%)", nil, "inflacao, % ao ano equivalente (ex. 4.5)")
  add("pag", "Pagto mes", nil, "mes do pagamento do saldo devedor")
  r = r + 1
  lista[#lista + 1] = {k = "arrconta", rot = "Arr. contas", rx = 6, pad = "(1,1)", ajuda = "TR e juros: metodo(0 exato,1 cima,2 baixo,3 prox),multiplo", x = 74, y = linhaY(r), w = 70}
  lista[#lista + 1] = {k = "conv", rot = "Conv.", rx = 152, pad = "(1)", ajuda = "conversao para a base: 1 truncar, 0 exato", x = 186, y = linhaY(r)}
  return lista
end

local function camposDaTela(t)
  if t == 1 then
    return camposTela1()
  end
  if t == 2 then
    return camposTela2()
  end
  return nil
end

local function irTela(t)
  if t < 1 then
    t = TOTALTELAS
  end
  if t > TOTALTELAS then
    t = 1
  end
  tela = t
  campo = 1
  substituir = true
end

local function irCampo(t, chave)
  irTela(t)
  local campos = camposDaTela(t)
  if campos == nil then
    return
  end
  for j = 1, #campos do
    if campos[j].k == chave then
      campo = j
    end
  end
end

local function moverCampo(passo)
  local campos = camposDaTela(tela)
  if campos == nil then
    irTela(tela + passo)
    return
  end
  local c = campo + passo
  if c < 1 then
    irTela(tela - 1)
    local anteriores = camposDaTela(tela)
    if anteriores ~= nil then
      campo = #anteriores
    end
  elseif c > #campos then
    irTela(tela + 1)
  else
    campo = c
    substituir = true
  end
end

local function campoAtual()
  local campos = camposDaTela(tela)
  if campos == nil or campos[campo] == nil then
    return nil
  end
  return campos[campo]
end

local function digitar(ch)
  local f = campoAtual()
  if f == nil then
    return
  end
  if substituir then
    val[f.k] = ""
  end
  substituir = false
  val[f.k] = val[f.k] .. ch
  msg = nil
end

local function apagar()
  local f = campoAtual()
  if f == nil then
    return
  end
  substituir = false
  val[f.k] = string.sub(val[f.k], 1, -2)
  msg = nil
end

local function limpar()
  local f = campoAtual()
  if f == nil then
    return
  end
  substituir = false
  val[f.k] = ""
  msg = nil
end

-- leitura dos campos e do Bloco 2 ---------------------------------------

-- numero para math.eval: troca o "e" da notacao cientifica (Lua API, 12.1)
local function numero(x)
  local s = string.gsub(tostring(x), "e", string.uchar(0xF000))
  return s
end

local function listaExpr(t)
  local partes = {}
  for j = 1, #t do
    partes[j] = numero(t[j])
  end
  return "{" .. table.concat(partes, ",") .. "}"
end

local function avaliar(s)
  if s == "" then
    return nil
  end
  local r = math.eval(s)
  if type(r) ~= "number" then
    return nil
  end
  return r
end

-- campo vazio devolve o padrao; texto invalido devolve nil
local function lerNum(s, padrao)
  local t = string.gsub(s, " ", "")
  if t == "" then
    return padrao
  end
  return avaliar(t)
end

-- "a,b,c" -> tabela de numeros; {} se vazio; nil se algum elemento for invalido
local function lerLista(s)
  local t = {}
  local resto = string.gsub(s, " ", "")
  if resto == "" then
    return t
  end
  resto = resto .. ","
  while resto ~= "" do
    local p = string.find(resto, ",", 1, true)
    local v = avaliar(string.sub(resto, 1, p - 1))
    if v == nil then
      return nil
    end
    t[#t + 1] = v
    resto = string.sub(resto, p + 1)
  end
  return t
end

-- campo vazio devolve o padrao; senao, lista lida
local function lerListaPadrao(s, padrao)
  local t = string.gsub(s, " ", "")
  if t == "" then
    return padrao
  end
  return lerLista(t)
end

local function inteiro(x)
  return x ~= nil and x == math.floor(x)
end

-- variavel do problema (gravada pelo Bloco 2); nil se nao existir
local function ler(nome)
  local ok, v = pcall(var.recall, nome)
  if ok then
    return v
  end
  return nil
end

-- validacoes; devolve dados ou nil, mensagem, tela e chave do campo
local function validar()
  local d = {}
  local n = ler("ci_qtd_periodos")
  local soma = ler("ci_soma")
  if type(n) ~= "number" or not inteiro(n) or n < 1 or type(soma) ~= "table" or #soma ~= n then
    return nil, "Calcule o Bloco 2 antes (ci_qtd_periodos, ci_soma)", 1, "valor"
  end
  d.n = n
  d.soma = soma

  d.valor = lerNum(val.valor, nil)
  if d.valor == nil or d.valor <= 0 then
    return nil, "Valor deve ser > 0", 1, "valor"
  end
  d.contrato = lerNum(val.contrato, "-")
  if d.contrato ~= "-" then
    if not inteiro(d.contrato) or d.contrato < 0 or d.contrato > n then
      return nil, "Contrato: vazio ou inteiro de 0 a " .. fmt(n), 1, "contrato"
    end
  end
  d.orig = lerNum(val.origem, nil)
  if d.orig ~= 1 and d.orig ~= 2 then
    return nil, "Origem deve ser 1 ou 2", 1, "origem"
  end

  local chaveMes = "meses"
  d.item = 0
  d.defas = 0
  if d.orig == 1 then
    d.meses = lerLista(val.meses)
    if d.meses == nil then
      return nil, "Meses: mes invalido na lista", 1, "meses"
    end
    if #d.meses == 0 then
      return nil, "Meses: falta pelo menos um mes", 1, "meses"
    end
  else
    chaveMes = "defas"
    local q = ler("ci_qtd_itens")
    if type(q) ~= "number" then
      return nil, "Calcule o Bloco 2 antes (ci_qtd_itens)", 1, "item"
    end
    d.item = lerNum(val.item, nil)
    if not inteiro(d.item) or d.item < 1 or d.item > q then
      return nil, "Item deve ser inteiro de 1 a " .. fmt(q), 1, "item"
    end
    d.defas = lerNum(val.defas, nil)
    if not inteiro(d.defas) or d.defas < 0 then
      return nil, "Defas. deve ser inteiro >= 0", 1, "defas"
    end
    local i = fmt(d.item)
    d.mesItem = ler("ci_mes_" .. i)
    d.modoItem = ler("ci_modo_" .. i)
    d.parItem = ler("ci_param_" .. i)
    d.totItem = ler("ci_total_" .. i)
    if type(d.mesItem) ~= "table" or type(d.modoItem) ~= "number" or type(d.totItem) ~= "number" then
      return nil, "Item " .. i .. ": faltam ci_mes, ci_modo ou ci_total", 1, "item"
    end
    d.meses = {}
    for j = 1, #d.mesItem do
      d.meses[j] = d.mesItem[j] + d.defas
    end
    if #d.meses == 0 then
      return nil, "Item " .. i .. ": ci_mes vazio", 1, "item"
    end
  end
  local visto = {}
  local maior = 0
  for j = 1, #d.meses do
    local m = d.meses[j]
    if not inteiro(m) or m < 1 or m > n then
      return nil, "Mes " .. fmt(m) .. " fora de 1 a N = " .. fmt(n), 1, chaveMes
    end
    if visto[m] then
      return nil, "Mes " .. fmt(m) .. " repetido", 1, chaveMes
    end
    visto[m] = true
    maior = math.max(maior, m)
  end

  d.modo = lerNum(val.modo, nil)
  if d.modo ~= 1 and d.modo ~= 2 and d.modo ~= 3 and d.modo ~= 4 then
    return nil, "Modo deve ser 1, 2, 3 ou 4", 1, "modo"
  end
  if d.modo == 4 and d.orig ~= 2 then
    return nil, "Modo 4 so com origem 2", 1, "modo"
  end
  d.par = {}
  if d.modo == 2 or d.modo == 3 then
    local rot = rotuloParam()
    d.par = lerLista(val.param)
    if d.par == nil then
      return nil, rot .. ": valor invalido", 1, "param"
    end
    if #d.par ~= #d.meses then
      return nil, rot .. ": " .. #d.par .. " para " .. #d.meses .. " meses", 1, "param"
    end
    local s = 0
    for j = 1, #d.par do
      s = s + d.par[j]
    end
    if d.modo == 2 then
      local dif = s - 1
      if dif > 1e-9 or dif < -1e-9 then
        return nil, "Soma dos percentuais = " .. fmt(100 * s) .. "%", 1, "param"
      end
    else
      local dif = d.valor - s
      if dif > 1e-9 or dif < -1e-9 then
        return nil, "Valor - soma dos valores = " .. fmt(dif), 1, "param"
      end
    end
  end

  -- distribuicao passada ao ci_dist: modo e parametros em texto
  d.dmodo = d.modo
  d.dpar = {}
  if d.modo == 2 or d.modo == 3 then
    for j = 1, #d.par do
      d.dpar[j] = numero(d.par[j])
    end
  elseif d.modo == 4 then
    local mi = d.modoItem
    if mi == 1 then
      d.dmodo = 1
    elseif mi == 2 or mi == 3 then
      if type(d.parItem) ~= "table" or #d.parItem ~= #d.mesItem then
        return nil, "Item " .. fmt(d.item) .. ": ci_param falta ou nao bate com ci_mes", 1, "item"
      end
      d.dmodo = 2
      for j = 1, #d.parItem do
        if mi == 2 then
          d.dpar[j] = numero(d.parItem[j])
        else
          d.dpar[j] = numero(d.parItem[j]) .. "/" .. numero(d.totItem)
        end
      end
    else
      return nil, "Item " .. fmt(d.item) .. ": ci_modo invalido", 1, "item"
    end
  end

  d.arr = lerListaPadrao(val.arrlib, {1, 1, 1})
  if d.arr == nil or #d.arr ~= 3 then
    return nil, "Arred. lib precisa de 3 numeros", 2, "arrlib"
  end
  if d.arr[1] ~= 0 and d.arr[1] ~= 1 and d.arr[1] ~= 2 and d.arr[1] ~= 3 then
    return nil, "Arred. lib: metodo deve ser 0, 1, 2 ou 3", 2, "arrlib"
  end
  if d.arr[2] <= 0 then
    return nil, "Arred. lib: multiplo deve ser > 0", 2, "arrlib"
  end
  if d.arr[3] ~= 0 and d.arr[3] ~= 1 then
    return nil, "Arred. lib: ajuste deve ser 1 (sim) ou 0 (nao)", 2, "arrlib"
  end

  local taxas = {{"tr", "TR"}, {"juros", "Juros"}, {"ipca", "Ipca"}}
  for k = 1, #taxas do
    local chave = taxas[k][1]
    local rot = taxas[k][2]
    local t = lerNum(val[chave], nil)
    if t == nil then
      return nil, rot .. ": falta valor ou valor invalido", 2, chave
    end
    if t <= -100 then
      return nil, rot .. ": deve ser > -100", 2, chave
    end
    d[chave] = t
  end

  d.pag = lerNum(val.pag, nil)
  if not inteiro(d.pag) or d.pag <= maior or d.pag > n then
    return nil, "Pagto: depois do mes " .. fmt(maior) .. " e <= N = " .. fmt(n), 2, "pag"
  end

  d.arrc = lerListaPadrao(val.arrconta, {1, 1})
  if d.arrc == nil or #d.arrc ~= 2 then
    return nil, "Arr. contas: digite metodo,multiplo", 2, "arrconta"
  end
  if d.arrc[1] ~= 0 and d.arrc[1] ~= 1 and d.arrc[1] ~= 2 and d.arrc[1] ~= 3 then
    return nil, "Arr. contas: metodo deve ser 0, 1, 2 ou 3", 2, "arrconta"
  end
  if d.arrc[1] ~= 0 and d.arrc[2] <= 0 then
    return nil, "Arr. contas: multiplo deve ser > 0", 2, "arrconta"
  end
  d.conv = lerNum(val.conv, 1)
  if d.conv ~= 0 and d.conv ~= 1 then
    return nil, "Conv. deve ser 1 (truncar) ou 0 (exato)", 2, "conv"
  end
  return d
end

-- calculo e gravacao ---------------------------------------------------

local function somaLista(t)
  local s = 0
  for j = 1, #t do
    s = s + t[j]
  end
  return s
end

local function calcular()
  local d, erro, telaErro, chave = validar()
  if d == nil then
    irCampo(telaErro, chave)
    msg = {erro, COR.falha}
    return
  end
  local n = d.n

  local expr = "pcc3412\\ci_dist(" .. numero(d.valor) .. "," .. listaExpr(d.meses) .. "," .. numero(d.dmodo)
    .. ",{" .. table.concat(d.dpar, ",") .. "}," .. numero(n) .. "," .. numero(d.arr[1])
    .. "," .. numero(d.arr[2]) .. "," .. numero(d.arr[3]) .. ")"
  local res, cod = math.eval(expr)
  if type(res) ~= "table" or #res ~= n then
    irCampo(1, "modo")
    msg = {"Erro no ci_dist, codigo " .. tostring(cod), COR.falha}
    return
  end
  -- ci_dist devolve valores negativos; liberacoes ficam positivas
  local lib = {}
  for j = 1, n do
    lib[j] = 0 - res[j]
  end

  local base = "pcc3412\\fp_col(" .. listaExpr(lib) .. "," .. numero(d.tr) .. "," .. numero(d.juros)
    .. "," .. numero(d.ipca) .. "," .. numero(d.pag) .. "," .. numero(d.arrc[1]) .. "," .. numero(d.arrc[2])
    .. "," .. numero(d.conv) .. ","
  local cols = {}
  for c = 1, 6 do
    local r, cc = math.eval(base .. c .. ")")
    if type(r) ~= "table" or #r ~= n then
      irCampo(2, "tr")
      msg = {"Erro no fp_col (coluna " .. c .. "), codigo " .. tostring(cc), COR.falha}
      return
    end
    cols[c] = r
  end

  local total = {}
  for j = 1, n do
    total[j] = d.soma[j] + cols[6][j]
  end
  local totais = {somaLista(lib), somaLista(cols[2]), somaLista(cols[3]), somaLista(cols[4]),
    somaLista(cols[6]), somaLista(total)}
  local perc = {}
  for k = 1, 4 do
    perc[k] = 100 * totais[k] / d.valor
  end

  -- saidas primeiro, depois entradas; anota as gravacoes que falharem
  local falhas = {}
  local function gravar(nome, valor)
    if var.store(nome, valor) ~= nil then
      falhas[#falhas + 1] = nome
    end
  end
  gravar("fp_lib", lib)
  gravar("fp_saldo", cols[1])
  gravar("fp_juros", cols[2])
  gravar("fp_pag", cols[3])
  gravar("fp_mov_nom", cols[4])
  gravar("fp_deflator", cols[5])
  gravar("fp_mov_base", cols[6])
  gravar("fp_total_base", total)
  gravar("fp_rotulos", ROTULOS)
  gravar("fp_totais", totais)
  gravar("fp_perc", perc)
  gravar("fp_valor", d.valor)
  gravar("fp_mes_contrato", d.contrato)
  gravar("fp_origem", d.orig)
  gravar("fp_item", d.item)
  gravar("fp_defasagem", d.defas)
  gravar("fp_mes", d.meses)
  gravar("fp_modo", d.modo)
  gravar("fp_param", d.par)
  gravar("fp_arr", d.arr)
  gravar("fp_taxa_tr", d.tr)
  gravar("fp_taxa_juros", d.juros)
  gravar("fp_taxa_ipca", d.ipca)
  gravar("fp_mes_pag", d.pag)
  gravar("fp_arr_conta", d.arrc)
  gravar("fp_conv", d.conv)

  resultado = {n = n, contrato = d.contrato, pag = d.pag, totais = totais, perc = perc}
  irTela(3)
  if #falhas == 0 then
    msg = {"Calculado. Listas fp_* gravadas.", COR.ok}
  else
    msg = {"Nao gravou: " .. table.concat(falhas, ", "), COR.falha}
  end
end

-- eventos ------------------------------------------------------------

local function executar(f, a)
  local ok, err = pcall(f, a)
  if not ok then
    msg = {"ERRO Lua: " .. tostring(err), COR.falha}
  end
  platform.window:invalidate()
end

function on.enterKey()
  executar(calcular)
end

function on.tabKey()
  executar(moverCampo, 1)
end

function on.backtabKey()
  executar(moverCampo, -1)
end

function on.backTabKey()
  executar(moverCampo, -1)
end

function on.arrowKey(key)
  if key == "up" then
    executar(moverCampo, -1)
  elseif key == "down" then
    executar(moverCampo, 1)
  elseif key == "left" then
    executar(irTela, tela - 1)
  elseif key == "right" then
    executar(irTela, tela + 1)
  end
end

function on.charIn(ch)
  local b = string.byte(ch)
  if b == 8 or b == 127 then
    executar(apagar)
  else
    executar(digitar, ch)
  end
end

function on.backspaceKey()
  executar(apagar)
end

function on.deleteKey()
  executar(apagar)
end

function on.clearKey()
  executar(limpar)
end

-- pintura ------------------------------------------------------------

local function desenharCampo(gc, w, f, temFoco)
  local x0 = f.x
  local y0 = f.y
  local larg = f.w or (w - 6 - x0)
  fonte(gc, "r", 9)
  if temFoco then
    caixa(gc, x0, y0, larg, 19, COR.destaque, COR.foco)
  else
    caixa(gc, x0, y0, larg, 19, COR.contorno, COR.fundo)
  end
  local s = cortar(gc, val[f.k], larg - 10, temFoco)
  local ls = gc:getStringWidth(s)
  if s == "" and f.pad ~= nil then
    cor(gc, COR.ajuda)
    texto(gc, cortar(gc, f.pad, larg - 12, false), x0 + 8, y0 + 15)
  end
  if temFoco and substituir and s ~= "" then
    cor(gc, COR.selecao)
    gc:fillRect(x0 + 3, y0 + 3, ls + 2, 13)
  end
  cor(gc, COR.texto)
  texto(gc, s, x0 + 4, y0 + 15)
  if temFoco then
    cor(gc, COR.destaque)
    gc:fillRect(x0 + 5 + ls, y0 + 4, 1, 12)
  end
end

local function desenharCampos(gc, w, campos)
  for k = 1, #campos do
    local f = campos[k]
    fonte(gc, "r", 9)
    cor(gc, COR.rotulo)
    texto(gc, f.rot, f.rx, f.y + 15)
    desenharCampo(gc, w, f, k == campo)
  end
end

local function desenharResultado(gc, w)
  fonte(gc, "r", 9)
  if resultado == nil then
    cor(gc, COR.texto)
    texto(gc, "Enter: calcula e grava as listas fp_*", 6, 42)
    return
  end
  local xTot = w - 76
  local xPerc = w - 6
  local function direita(s, x, yb)
    texto(gc, s, x - gc:getStringWidth(s), yb)
  end
  local c = "-"
  if resultado.contrato ~= "-" then
    c = fmt(resultado.contrato)
  end
  cor(gc, COR.texto)
  texto(gc, "N = " .. fmt(resultado.n) .. "   contrato mes " .. c .. "   pagamento mes " .. fmt(resultado.pag), 6, 40)
  cor(gc, COR.rotulo)
  direita("TOTAL", xTot, 58)
  direita("%", xPerc, 58)
  for k = 1, #ROT_TOT do
    local yb = 58 + 17 * k
    cor(gc, COR.rotulo)
    texto(gc, ROT_TOT[k], 6, yb)
    cor(gc, COR.texto)
    direita(numTela(resultado.totais[k]), xTot, yb)
    if k <= 4 then
      direita(duas(resultado.perc[k]) .. "%", xPerc, yb)
    end
  end
end

local function desenharMensagem(gc, w, h)
  fonte(gc, "r", 9)
  local passo = 18
  local partes = quebrar(gc, msg[1], w - 12)
  if #partes > 1 then
    fonte(gc, "r", 7)
    passo = 12
    partes = quebrar(gc, msg[1], w - 12)
  end
  local alt = passo * #partes + 4
  local y0 = h - alt
  cor(gc, msg[2])
  gc:fillRect(0, y0, w, alt)
  cor(gc, COR.fundo)
  for k = 1, #partes do
    texto(gc, partes[k], 6, y0 + passo * k - 2)
  end
end

function on.paint(gc)
  local w = platform.window:width()
  local h = platform.window:height()
  if w == 0 or h == 0 then
    return
  end

  cor(gc, COR.fundo)
  gc:fillRect(0, 0, w, h)

  -- barra de titulo e indicador das telas
  cor(gc, COR.selecao)
  gc:fillRect(0, 0, w, 22)
  fonte(gc, "b", 10)
  cor(gc, COR.barraTexto)
  texto(gc, TITULOS[tela], 6, 17)
  for t = 1, TOTALTELAS do
    if t == tela then
      cor(gc, COR.destaque)
    else
      cor(gc, COR.ajuda)
    end
    gc:fillRect(w - 6 - (TOTALTELAS - t + 1) * 10 + 4, 8, 6, 6)
  end

  -- conteudo da tela
  local campos = camposDaTela(tela)
  if campos ~= nil and campo > #campos then
    campo = #campos
  end
  local ajuda = ""
  if campos ~= nil then
    desenharCampos(gc, w, campos)
    ajuda = campos[campo].ajuda
  else
    desenharResultado(gc, w)
    if resultado ~= nil then
      ajuda = LEGENDA
    end
  end

  fonte(gc, "r", 7)
  cor(gc, COR.texto)
  texto(gc, ajuda, 6, 172)
  cor(gc, COR.ajuda)
  texto(gc, "Tab/setas: campo   <- ->: tela   Enter: calcular", 6, 184)

  if msg ~= nil then
    desenharMensagem(gc, w, h)
  end
end
