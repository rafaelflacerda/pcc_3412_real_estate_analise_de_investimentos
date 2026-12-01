platform.apiLevel = '2.0'

-- Bloco 1: contas da implantacao
-- Telas: Geral (N e itens), uma tela por item e Resultado.
-- Enter valida, chama pcc3412\ci_dist para cada item e grava as listas ci_*.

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

local NOMES = {
  "Terreno e despesas correlatas",
  "Projetos, planejamento e estruturacao",
  "Construcao do empreendimento",
}
local MAXITENS = 6

local ROT_GERAL = {"Periodos N", "Itens"}
local AJUDA_GERAL = {"numero de periodos N, inteiro >= 1", "numero de itens, inteiro de 1 a 6"}
local ROT_ITEM = {"Nome", "Total", "Modo", "Meses", "Param.", "Arred."}
local AJUDA_ITEM = {
  "1, 2 ou 3 = nome padrao; ou nome livre",
  "total do item, positivo",
  "1 igual, 2 percentual, 3 valores por periodo",
  "meses separados por virgula, ex. 6,7,8",
  "um por mes, separados por virgula (ex. 25/300)",
  "metodo(0 exato,1 cima,2 baixo,3 prox),multiplo,ajuste(1/0)",
}

-- campos digitados (texto)
local geral = {"", "3"}
local itens = {}
for i = 1, MAXITENS do
  itens[i] = {"", "", "1", "", "", "1,1,1"}
  if NOMES[i] then
    itens[i][1] = NOMES[i]
  end
end

local tela = 1
local campo = 1
local substituir = true
local msg = nil
local legenda = {}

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

-- quebra o texto em linhas de largura larg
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

-- telas e campos -------------------------------------------------------

local function qtdItens()
  local q = tonumber(geral[2])
  if q ~= nil and q == math.floor(q) and q >= 1 and q <= MAXITENS then
    return q
  end
  return 0
end

local function totalTelas()
  return qtdItens() + 2
end

local function itemDaTela(t)
  if t >= 2 and t <= qtdItens() + 1 then
    return t - 1
  end
  return nil
end

local function camposDaTela(t)
  if t == 1 then
    return geral
  end
  local i = itemDaTela(t)
  if i ~= nil then
    return itens[i]
  end
  return nil
end

local function nomeItem(s)
  local k = tonumber(s)
  if k ~= nil and NOMES[k] ~= nil then
    return NOMES[k]
  end
  return s
end

-- ao sair do campo Nome, troca 1, 2 ou 3 pelo nome padrao
local function sairCampo()
  local i = itemDaTela(tela)
  if i ~= nil and campo == 1 then
    itens[i][1] = nomeItem(itens[i][1])
  end
end

local function irTela(t)
  sairCampo()
  local total = totalTelas()
  if t < 1 then
    t = total
  end
  if t > total then
    t = 1
  end
  tela = t
  campo = 1
  substituir = true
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
    sairCampo()
    campo = c
    substituir = true
  end
end

local function digitar(ch)
  local campos = camposDaTela(tela)
  if campos == nil then
    return
  end
  if substituir then
    campos[campo] = ""
  end
  substituir = false
  campos[campo] = campos[campo] .. ch
  msg = nil
end

local function apagar()
  local campos = camposDaTela(tela)
  if campos == nil then
    return
  end
  substituir = false
  campos[campo] = string.sub(campos[campo], 1, -2)
  msg = nil
end

local function limpar()
  local campos = camposDaTela(tela)
  if campos == nil then
    return
  end
  substituir = false
  campos[campo] = ""
  msg = nil
end

-- leitura dos campos ---------------------------------------------------

local function fmt(x)
  return string.format("%.10g", x)
end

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
  s = string.gsub(s, " ", "")
  if s == "" then
    return nil
  end
  local r = math.eval(s)
  if type(r) ~= "number" then
    return nil
  end
  return r
end

-- "a,b,c" -> tabela de numeros; nil se algum elemento for invalido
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

local function inteiro(x)
  return x ~= nil and x == math.floor(x)
end

-- validacoes da estrutura do bloco; devolve dados ou nil, mensagem e tela
local function validar()
  local n = avaliar(geral[1])
  if not inteiro(n) or n < 1 then
    return nil, "N deve ser inteiro >= 1", 1
  end
  local q = qtdItens()
  if q == 0 then
    return nil, "Itens deve ser inteiro de 1 a 6", 1
  end
  local dados = {n = n, q = q}
  for i = 1, q do
    local c = itens[i]
    local t = i + 1
    local pre = "Item " .. i .. ": "
    local nome = nomeItem(c[1])
    if nome == "" then
      return nil, pre .. "falta o nome", t
    end
    local total = avaliar(c[2])
    if total == nil or total <= 0 then
      return nil, pre .. "total deve ser > 0", t
    end
    local modo = avaliar(c[3])
    if modo ~= 1 and modo ~= 2 and modo ~= 3 then
      return nil, pre .. "modo deve ser 1, 2 ou 3", t
    end
    local meses = lerLista(c[4])
    if meses == nil then
      return nil, pre .. "mes invalido na lista", t
    end
    if #meses == 0 then
      return nil, pre .. "falta pelo menos um mes", t
    end
    local visto = {}
    for j = 1, #meses do
      local m = meses[j]
      if not inteiro(m) or m < 1 or m > n then
        return nil, pre .. "mes " .. fmt(m) .. " fora de 1 a " .. fmt(n), t
      end
      if visto[m] then
        return nil, pre .. "mes " .. fmt(m) .. " repetido", t
      end
      visto[m] = true
    end
    local par = {}
    if modo ~= 1 then
      par = lerLista(c[5])
      if par == nil then
        return nil, pre .. "valor invalido em Param.", t
      end
      if #par ~= #meses then
        return nil, pre .. #par .. " em Param. para " .. #meses .. " meses", t
      end
      local soma = 0
      for j = 1, #par do
        soma = soma + par[j]
      end
      if modo == 2 then
        local dif = soma - 1
        if dif > 1e-9 or dif < -1e-9 then
          return nil, pre .. "soma dos percentuais = " .. fmt(100 * soma) .. "%", t
        end
      else
        local dif = total - soma
        if dif > 1e-9 or dif < -1e-9 then
          return nil, pre .. "total - soma dos valores = " .. fmt(dif), t
        end
      end
    end
    local arr = lerLista(c[6])
    if arr == nil or #arr ~= 3 then
      return nil, pre .. "Arred. precisa de 3 numeros", t
    end
    if arr[1] ~= 0 and arr[1] ~= 1 and arr[1] ~= 2 and arr[1] ~= 3 then
      return nil, pre .. "metodo deve ser 0, 1, 2 ou 3", t
    end
    if arr[2] <= 0 then
      return nil, pre .. "multiplo deve ser > 0", t
    end
    if arr[3] ~= 0 and arr[3] ~= 1 then
      return nil, pre .. "ajuste deve ser 1 (sim) ou 0 (nao)", t
    end
    dados[i] = {nome = nome, total = total, modo = modo, meses = meses, par = par, arr = arr}
  end
  return dados
end

-- calculo e gravacao ---------------------------------------------------

local function zeros(n)
  local t = {}
  for j = 1, n do
    t[j] = 0
  end
  return t
end

local function calcular()
  local dados, erro, telaErro = validar()
  if dados == nil then
    irTela(telaErro)
    msg = {erro, COR.falha}
    return
  end
  local n = dados.n
  local cols = {}
  for i = 1, MAXITENS do
    if i <= dados.q then
      local d = dados[i]
      local expr = "pcc3412\\ci_dist(" .. numero(d.total) .. "," .. listaExpr(d.meses)
        .. "," .. numero(d.modo) .. "," .. listaExpr(d.par) .. "," .. numero(n)
        .. "," .. numero(d.arr[1]) .. "," .. numero(d.arr[2]) .. "," .. numero(d.arr[3]) .. ")"
      local res, cod = math.eval(expr)
      if type(res) ~= "table" or #res ~= n then
        irTela(i + 1)
        msg = {"Item " .. i .. ": erro no ci_dist, codigo " .. tostring(cod), COR.falha}
        return
      end
      cols[i] = res
    else
      cols[i] = zeros(n)
    end
  end

  local meses = {}
  local soma = zeros(n)
  for j = 1, n do
    meses[j] = j
    for i = 1, MAXITENS do
      soma[j] = soma[j] + cols[i][j]
    end
  end
  local totais = {}
  for i = 1, MAXITENS do
    totais[i] = 0
    for j = 1, n do
      totais[i] = totais[i] + cols[i][j]
    end
  end
  totais[7] = 0
  for j = 1, n do
    totais[7] = totais[7] + soma[j]
  end
  local perc = {}
  local nomes = {}
  for i = 1, MAXITENS do
    perc[i] = 100 * totais[i] / totais[7]
    if i <= dados.q then
      nomes[i] = dados[i].nome
    else
      nomes[i] = "-"
    end
  end
  perc[7] = 100
  nomes[7] = "Contas da implantacao"

  -- saidas primeiro, depois entradas; anota as gravacoes que falharem
  local falhas = {}
  local function gravar(nome, valor)
    if var.store(nome, valor) ~= nil then
      falhas[#falhas + 1] = nome
    end
  end
  gravar("ci_meses", meses)
  for i = 1, MAXITENS do
    gravar("ci_col_" .. i, cols[i])
  end
  gravar("ci_soma", soma)
  gravar("ci_totais", totais)
  gravar("ci_perc", perc)
  gravar("ci_nomes", nomes)
  gravar("ci_qtd_periodos", n)
  gravar("ci_qtd_itens", dados.q)
  for i = 1, dados.q do
    local d = dados[i]
    gravar("ci_nome_" .. i, d.nome)
    gravar("ci_total_" .. i, d.total)
    gravar("ci_mes_" .. i, d.meses)
    gravar("ci_modo_" .. i, d.modo)
    gravar("ci_param_" .. i, d.par)
    gravar("ci_arr_" .. i, d.arr)
  end

  legenda = {}
  for i = 1, dados.q do
    legenda[i] = {i .. " " .. nomes[i], fmt(totais[i]), string.format("%.2f%%", perc[i])}
  end
  legenda[dados.q + 1] = {nomes[7], fmt(totais[7]), "100.00%"}

  irTela(totalTelas())
  if #falhas == 0 then
    msg = {"Calculado. Listas ci_* gravadas.", COR.ok}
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

local function desenharCampos(gc, w, campos, rotulos)
  for k = 1, #campos do
    local y0 = 26 + (k - 1) * 22
    local yb = y0 + 15
    local x0 = 74
    local larg = w - 6 - x0
    local temFoco = (k == campo)
    fonte(gc, "r", 9)
    cor(gc, COR.rotulo)
    texto(gc, rotulos[k], 6, yb)
    if temFoco then
      caixa(gc, x0, y0, larg, 19, COR.destaque, COR.foco)
    else
      caixa(gc, x0, y0, larg, 19, COR.contorno, COR.fundo)
    end
    local s = cortar(gc, campos[k], larg - 10, temFoco)
    local ls = gc:getStringWidth(s)
    if temFoco and substituir and s ~= "" then
      cor(gc, COR.selecao)
      gc:fillRect(x0 + 3, y0 + 3, ls + 2, 13)
    end
    cor(gc, COR.texto)
    texto(gc, s, x0 + 4, yb)
    if temFoco then
      cor(gc, COR.destaque)
      gc:fillRect(x0 + 5 + ls, y0 + 4, 1, 12)
    end
  end
end

local function desenharResultado(gc, w)
  fonte(gc, "r", 9)
  local xTotal = w - 66
  local xPerc = w - 6
  if #legenda == 0 then
    cor(gc, COR.texto)
    texto(gc, "Enter: calcula e grava as listas ci_*", 6, 42)
    return
  end
  cor(gc, COR.rotulo)
  texto(gc, "Item (coluna ci_col_i)", 6, 42)
  texto(gc, "TOTAL", xTotal - gc:getStringWidth("TOTAL"), 42)
  texto(gc, "%", xPerc - gc:getStringWidth("%"), 42)
  for k = 1, #legenda do
    local yb = 42 + 17 * k
    local l = legenda[k]
    cor(gc, COR.texto)
    texto(gc, cortar(gc, l[1], xTotal - 60, false), 6, yb)
    texto(gc, l[2], xTotal - gc:getStringWidth(l[2]), yb)
    texto(gc, l[3], xPerc - gc:getStringWidth(l[3]), yb)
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
  local total = totalTelas()
  local i = itemDaTela(tela)

  cor(gc, COR.fundo)
  gc:fillRect(0, 0, w, h)

  -- barra de titulo e indicador das telas
  cor(gc, COR.selecao)
  gc:fillRect(0, 0, w, 22)
  local titulo = "Resultado"
  if tela == 1 then
    titulo = "Bloco 1 - Geral"
  elseif i ~= nil then
    titulo = "Item " .. i .. " de " .. qtdItens()
  end
  fonte(gc, "b", 10)
  cor(gc, COR.barraTexto)
  texto(gc, titulo, 6, 17)
  for t = 1, total do
    if t == tela then
      cor(gc, COR.destaque)
    else
      cor(gc, COR.ajuda)
    end
    gc:fillRect(w - 6 - (total - t + 1) * 10 + 4, 8, 6, 6)
  end

  -- conteudo da tela
  local ajuda = ""
  if tela == 1 then
    desenharCampos(gc, w, geral, ROT_GERAL)
    ajuda = AJUDA_GERAL[campo]
  elseif i ~= nil then
    local rotulos = {}
    for k = 1, #ROT_ITEM do
      rotulos[k] = ROT_ITEM[k]
    end
    if itens[i][3] == "2" then
      rotulos[5] = "Percent."
    elseif itens[i][3] == "3" then
      rotulos[5] = "Valores"
    end
    desenharCampos(gc, w, itens[i], rotulos)
    ajuda = AJUDA_ITEM[campo]
  else
    desenharResultado(gc, w)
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
