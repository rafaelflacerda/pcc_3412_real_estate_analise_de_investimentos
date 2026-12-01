platform.apiLevel = '2.0'

-- Bloco 1: parametros de atratividade
-- Telas: Referencia, Taxas de atratividade e Resultado.
-- Enter valida, chama pcc3412\pa_calcref e pcc3412\pa_calctat e grava as listas pa_*.
-- Campo vazio vale o padrao mostrado entre parenteses.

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

local MAXTAT = 3
local TOTALTELAS = 3
local TITULOS = {"Bloco 1 - Referencia", "Taxas de atratividade", "Resultado"}

local ROT_REF = {"ef bruta", "nom bruta", "nom liq", "ef liq"}
local ROT_TAT = {"nom", "ef", "arred", "eq bruta"}
local LEGENDA = {
  "nom = nominal (inclui inflacao adiante); ef = moeda da base;",
  "liq e tat = depois de impostos; eq bruta = tat arred / (1 - p)",
}

-- campos digitados (texto); vazio = padrao
local val = {origem = "", taxa = "", multref = "", infl = "", inflref = "", ir = "", qtd = "", arr = ""}
for k = 1, MAXTAT do
  val["m" .. k] = ""
  val["b" .. k] = ""
  val["p" .. k] = ""
end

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

-- quebra o texto em linhas de largura larg, palavra a palavra
local function quebrarPalavras(gc, s, larg)
  local linhas = {}
  local atual = ""
  local resto = s .. " "
  while resto ~= "" do
    local p = string.find(resto, " ", 1, true)
    local palavra = string.sub(resto, 1, p - 1)
    resto = string.sub(resto, p + 1)
    local tenta = palavra
    if atual ~= "" then
      tenta = atual .. " " .. palavra
    end
    if atual ~= "" and gc:getStringWidth(tenta) > larg then
      linhas[#linhas + 1] = atual
      atual = palavra
    else
      atual = tenta
    end
  end
  if atual ~= "" then
    linhas[#linhas + 1] = atual
  end
  return linhas
end

-- duas casas, empate para cima; 1e-9 cobre 10.624999... vindo da conversao
local function duas(x)
  return string.format("%.2f", math.floor(x * 100 + 0.5 + 1e-9) / 100)
end

-- telas e campos -------------------------------------------------------

local function linhaY(r)
  return 26 + (r - 1) * 22
end

local function origemDois()
  return tonumber(val.origem) == 2
end

local function qtdTat()
  local q = tonumber(val.qtd)
  if q ~= nil and q == math.floor(q) and q >= 1 and q <= MAXTAT then
    return q
  end
  return 0
end

-- cada campo: chave em val, rotulo, padrao, ajuda, posicao e largura (nil = ate a borda)
local function camposTela1()
  local lista = {}
  local function add(k, rot, pad, ajuda)
    local n = #lista + 1
    lista[n] = {k = k, rot = rot, pad = pad, ajuda = ajuda, x = 74, y = linhaY(n)}
  end
  add("origem", "Origem", nil, "1 nominal bruta (CDI, Selic); 2 efetiva bruta (NTN-B)")
  add("taxa", "Taxa ref.", nil, "taxa bruta informada, % a.a. (ex. 12.5)")
  if not origemDois() then
    add("multref", "Mult. ref.", "(1)", "multiplo sobre a taxa informada; vazio = 1")
  end
  add("infl", "Inflacao", nil, "inflacao arbitrada adiante (i), % a.a.")
  if not origemDois() then
    add("inflref", "Infl. ref.", "(= adiante)", "inflacao embutida na taxa (i0), % a.a.; vazio = adiante")
  end
  add("ir", "IR", "(15)", "aliquota do imposto, %; vazio = 15")
  return lista
end

local function camposTela2()
  local lista = {}
  lista[1] = {k = "qtd", ajuda = "quantidade de tat, inteiro de 1 a 3", x = 74, y = linhaY(1), w = 40}
  for k = 1, qtdTat() do
    local y = linhaY(2 + k)
    lista[#lista + 1] = {k = "m" .. k, ajuda = "tat " .. k .. ": multiplo, > 0", x = 74, y = y, w = 76}
    lista[#lista + 1] = {k = "b" .. k, ajuda = "tat " .. k .. ": base do multiplo, 1 nominal ou 2 efetiva", x = 154, y = y, w = 76}
    lista[#lista + 1] = {k = "p" .. k, pad = "(0)", ajuda = "tat " .. k .. ": p, % que sai da receita bruta; vazio = 0", x = 234, y = y}
  end
  lista[#lista + 1] = {k = "arr", pad = "(1,0.1)", ajuda = "metodo(0 exato,1 cima,2 baixo,3 prox),multiplo; vazio = 1,0.1", x = 74, y = linhaY(6)}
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

-- leitura dos campos ---------------------------------------------------

-- numero para math.eval: troca o "e" da notacao cientifica (Lua API, 12.1)
local function numero(x)
  local s = string.gsub(tostring(x), "e", string.uchar(0xF000))
  return s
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

-- "a,b" -> tabela de numeros; nil se algum elemento for invalido
local function lerLista(s)
  local t = {}
  local resto = s .. ","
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

-- validacoes; devolve dados ou nil, mensagem, tela e chave do campo
local function validar()
  local d = {}
  d.orig = lerNum(val.origem, nil)
  if d.orig ~= 1 and d.orig ~= 2 then
    return nil, "Origem deve ser 1 ou 2", 1, "origem"
  end
  d.taxa = lerNum(val.taxa, nil)
  if d.taxa == nil then
    return nil, "Taxa ref.: falta valor ou valor invalido", 1, "taxa"
  end
  d.m0 = 1
  if d.orig == 1 then
    d.m0 = lerNum(val.multref, 1)
    if d.m0 == nil then
      return nil, "Mult. ref.: valor invalido", 1, "multref"
    end
  end
  d.infl = lerNum(val.infl, nil)
  if d.infl == nil then
    return nil, "Inflacao: falta valor ou valor invalido", 1, "infl"
  end
  d.iref = d.infl
  if d.orig == 1 then
    d.iref = lerNum(val.inflref, d.infl)
    if d.iref == nil then
      return nil, "Infl. ref.: valor invalido", 1, "inflref"
    end
  end
  d.ir = lerNum(val.ir, 15)
  if d.ir == nil then
    return nil, "IR: valor invalido", 1, "ir"
  end
  d.q = lerNum(val.qtd, nil)
  if not inteiro(d.q) or d.q < 1 or d.q > MAXTAT then
    return nil, "Qtd tat deve ser inteiro de 1 a 3", 2, "qtd"
  end
  d.m = {}
  d.b = {}
  d.p = {}
  for k = 1, d.q do
    local pre = "tat " .. k .. ": "
    local m = lerNum(val["m" .. k], nil)
    if m == nil then
      return nil, pre .. "falta o multiplo ou valor invalido", 2, "m" .. k
    end
    if m <= 0 then
      return nil, pre .. "multiplo deve ser > 0", 2, "m" .. k
    end
    local b = lerNum(val["b" .. k], nil)
    if b ~= 1 and b ~= 2 then
      return nil, pre .. "base deve ser 1 ou 2", 2, "b" .. k
    end
    local p = lerNum(val["p" .. k], 0)
    if p == nil or p < 0 or p >= 100 then
      return nil, pre .. "p deve ser de 0 a menos de 100", 2, "p" .. k
    end
    d.m[k] = m
    d.b[k] = b
    d.p[k] = p
  end
  local s = string.gsub(val.arr, " ", "")
  if s == "" then
    d.arr = {1, 0.1}
  else
    d.arr = lerLista(s)
  end
  if d.arr == nil or #d.arr ~= 2 then
    return nil, "Arred.: digite metodo,multiplo", 2, "arr"
  end
  local met = d.arr[1]
  if met ~= 0 and met ~= 1 and met ~= 2 and met ~= 3 then
    return nil, "Arred.: metodo deve ser 0, 1, 2 ou 3", 2, "arr"
  end
  if met ~= 0 and d.arr[2] <= 0 then
    return nil, "Arred.: multiplo deve ser > 0", 2, "arr"
  end
  return d
end

-- calculo e gravacao ---------------------------------------------------

local function calcular()
  local d, erro, telaErro, chave = validar()
  if d == nil then
    irCampo(telaErro, chave)
    msg = {erro, COR.falha}
    return
  end

  local expr = "pcc3412\\pa_calcref(" .. numero(d.taxa) .. "," .. numero(d.orig) .. "," .. numero(d.infl)
    .. "," .. numero(d.iref) .. "," .. numero(d.ir) .. "," .. numero(d.m0) .. ")"
  local ref, cod = math.eval(expr)
  if type(ref) ~= "table" or #ref ~= 4 then
    irTela(1)
    msg = {"Erro no pa_calcref, codigo " .. tostring(cod), COR.falha}
    return
  end

  local tatNom = {}
  local tatEf = {}
  local tatArr = {}
  local eqBruta = {}
  local rotTat = {}
  for k = 1, d.q do
    local e = "pcc3412\\pa_calctat(" .. numero(ref[3]) .. "," .. numero(ref[4]) .. "," .. numero(d.infl)
      .. "," .. numero(d.m[k]) .. "," .. numero(d.b[k]) .. "," .. numero(d.arr[1])
      .. "," .. numero(d.arr[2]) .. "," .. numero(d.p[k]) .. ")"
    local res, c = math.eval(e)
    if type(res) ~= "table" or #res ~= 4 then
      irCampo(2, "m" .. k)
      msg = {"tat " .. k .. ": erro no pa_calctat, codigo " .. tostring(c), COR.falha}
      return
    end
    tatNom[k] = res[1]
    tatEf[k] = res[2]
    tatArr[k] = res[3]
    eqBruta[k] = res[4]
    rotTat[k] = "tat " .. k
  end

  -- saidas primeiro, depois entradas; anota as gravacoes que falharem
  local falhas = {}
  local function gravar(nome, valor)
    if var.store(nome, valor) ~= nil then
      falhas[#falhas + 1] = nome
    end
  end
  gravar("pa_rot_ref", ROT_REF)
  gravar("pa_ref", ref)
  gravar("pa_rot_tat", rotTat)
  gravar("pa_tat_nom", tatNom)
  gravar("pa_tat_ef", tatEf)
  gravar("pa_tat_arr", tatArr)
  gravar("pa_eq_bruta", eqBruta)
  gravar("pa_origem", d.orig)
  gravar("pa_taxa_ref", d.taxa)
  gravar("pa_mult_ref", d.m0)
  gravar("pa_taxa_ipca", d.infl)
  gravar("pa_ipca_ref", d.iref)
  gravar("pa_ir", d.ir)
  gravar("pa_qtd_tat", d.q)
  gravar("pa_mult", d.m)
  gravar("pa_base", d.b)
  gravar("pa_desp", d.p)
  gravar("pa_arr", d.arr)

  resultado = {ref = ref, nom = tatNom, ef = tatEf, arr = tatArr, eq = eqBruta}
  irTela(3)
  if #falhas == 0 then
    msg = {"Calculado. Listas pa_* gravadas.", COR.ok}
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

local function desenharTela1(gc, w, campos)
  for k = 1, #campos do
    fonte(gc, "r", 9)
    cor(gc, COR.rotulo)
    texto(gc, campos[k].rot, 6, campos[k].y + 15)
    desenharCampo(gc, w, campos[k], k == campo)
  end
end

local function desenharTela2(gc, w, campos)
  local q = qtdTat()
  fonte(gc, "r", 9)
  cor(gc, COR.rotulo)
  texto(gc, "Qtd tat", 6, linhaY(1) + 15)
  texto(gc, "Mult", 78, linhaY(2) + 15)
  texto(gc, "Base", 158, linhaY(2) + 15)
  texto(gc, "p (%)", 238, linhaY(2) + 15)
  for k = 1, MAXTAT do
    if k <= q then
      cor(gc, COR.rotulo)
    else
      cor(gc, COR.ajuda)
    end
    texto(gc, "tat " .. k, 6, linhaY(2 + k) + 15)
  end
  cor(gc, COR.rotulo)
  texto(gc, "Arred.", 6, linhaY(6) + 15)
  for k = 1, #campos do
    desenharCampo(gc, w, campos[k], k == campo)
  end
end

local function desenharResultado(gc, w)
  fonte(gc, "r", 9)
  if resultado == nil then
    cor(gc, COR.texto)
    texto(gc, "Enter: calcula e grava as listas pa_*", 6, 42)
    return
  end
  local dir = {w - 186, w - 126, w - 66, w - 6}
  local function direita(s, k, yb)
    texto(gc, s, dir[k] - gc:getStringWidth(s), yb)
  end
  cor(gc, COR.rotulo)
  texto(gc, "Referencia", 6, 40)
  for k = 1, 4 do
    direita(ROT_REF[k], k, 40)
  end
  cor(gc, COR.texto)
  for k = 1, 4 do
    direita(duas(resultado.ref[k]), k, 57)
  end
  cor(gc, COR.rotulo)
  texto(gc, "tat", 6, 80)
  for k = 1, 4 do
    direita(ROT_TAT[k], k, 80)
  end
  cor(gc, COR.texto)
  for j = 1, #resultado.nom do
    local yb = 80 + 17 * j
    texto(gc, "tat " .. j, 6, yb)
    direita(duas(resultado.nom[j]), 1, yb)
    direita(duas(resultado.ef[j]), 2, yb)
    direita(duas(resultado.arr[j]), 3, yb)
    direita(duas(resultado.eq[j]), 4, yb)
  end
  fonte(gc, "r", 7)
  local yb = 148
  for k = 1, #LEGENDA do
    local linhas = quebrarPalavras(gc, LEGENDA[k], w - 12)
    for j = 1, #linhas do
      texto(gc, linhas[j], 6, yb)
      yb = yb + 11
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
  if tela == 1 then
    desenharTela1(gc, w, campos)
    ajuda = campos[campo].ajuda
  elseif tela == 2 then
    desenharTela2(gc, w, campos)
    ajuda = campos[campo].ajuda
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
