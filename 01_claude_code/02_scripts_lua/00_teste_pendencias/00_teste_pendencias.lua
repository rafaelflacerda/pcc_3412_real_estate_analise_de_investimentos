platform.apiLevel = '2.0'

-- Teste de pendencias (antes do Bloco 1)
-- Enter: grava tst_total_2 e tst_lista_1 com var.store, le de volta com
-- var.recall e chama pcc3412\tst_dobra_1 por math.eval.
-- Cada Enter regrava tst_lista_1 com valores novos.

local COR = {
  fundo = {40, 42, 54},
  selecao = {68, 71, 90},
  texto = {248, 248, 242},
  rotulo = {189, 147, 249},
  ok = {80, 250, 123},
  falha = {255, 85, 85},
  barraTexto = {139, 233, 253},
}

-- distancia do topo do texto ate a base, por tamanho (.claude/rules/lua.md)
local RECUO = {[7] = 10, [9] = 13, [10] = 15}
local recuo = 13
local MAXCAR = 44

local contador = 0
local linhas = {}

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

local function formatar(v)
  if type(v) == "table" then
    local partes = {}
    for i = 1, #v do
      partes[i] = tostring(v[i])
    end
    return "{" .. table.concat(partes, ", ") .. "}"
  end
  return tostring(v)
end

-- quebra textos longos em pedacos de MAXCAR caracteres
local function linha(s, c)
  for i = 1, string.len(s), MAXCAR do
    linhas[#linhas + 1] = {string.sub(s, i, i + MAXCAR - 1), c}
  end
end

local function numero(x)
  local s = string.gsub(tostring(x), "e", string.uchar(0xF000))
  return s
end

local function testar()
  linhas = {}
  contador = contador + 1
  linha("Enter numero " .. contador, COR.rotulo)

  -- 1d: nome com dois "_" gravado e lido pelo Lua
  local erro = var.store("tst_total_2", 7)
  if erro == nil then
    linha("1d store tst_total_2: ok", COR.ok)
  else
    linha("1d store tst_total_2: ERRO " .. tostring(erro), COR.falha)
  end
  local valor, msg = var.recall("tst_total_2")
  if valor == nil then
    linha("1d recall tst_total_2: ERRO " .. tostring(msg), COR.falha)
  else
    linha("1d recall tst_total_2 = " .. formatar(valor) .. " (esperado 7)", COR.texto)
  end

  -- 2 e 3: lista gravada pelo Lua, com valores novos a cada Enter
  local lista = {contador, 10 * contador, 100 * contador}
  erro = var.store("tst_lista_1", lista)
  if erro == nil then
    linha("2 store tst_lista_1: ok", COR.ok)
  else
    linha("2 store tst_lista_1: ERRO " .. tostring(erro), COR.falha)
  end
  valor, msg = var.recall("tst_lista_1")
  if valor == nil then
    linha("2 recall tst_lista_1: ERRO " .. tostring(msg), COR.falha)
  else
    linha("2 recall tst_lista_1 = " .. formatar(valor), COR.texto)
  end

  -- 4: funcao da biblioteca chamada por math.eval
  local expr = "pcc3412\\tst_dobra_1(" .. numero(contador) .. ")"
  local res, cod = math.eval(expr)
  if res == nil then
    linha("4 math.eval: ERRO codigo " .. tostring(cod), COR.falha)
  else
    linha("4 tst_dobra_1(" .. contador .. ") = " .. formatar(res)
      .. " (esperado " .. (2 * contador) .. ")", COR.texto)
  end

  linha("Enter de novo: regrava tst_lista_1", COR.rotulo)
end

linha("Pendencias 1d, 2, 3 e 4", COR.rotulo)
linha("Enter: grava tst_total_2 e tst_lista_1", COR.texto)
linha("com var.store, le com var.recall e", COR.texto)
linha("chama pcc3412\\tst_dobra_1 por math.eval.", COR.texto)
linha("Cada Enter regrava tst_lista_1", COR.texto)
linha("com valores novos (teste 3).", COR.texto)

function on.enterKey()
  local ok, err = pcall(testar)
  if not ok then
    linha("ERRO Lua: " .. tostring(err), COR.falha)
  end
  platform.window:invalidate()
end

function on.paint(gc)
  local w = platform.window:width()
  local h = platform.window:height()
  if w == 0 or h == 0 then
    return
  end
  cor(gc, COR.fundo)
  gc:fillRect(0, 0, w, h)
  cor(gc, COR.selecao)
  gc:fillRect(0, 0, w, 22)
  fonte(gc, "b", 10)
  cor(gc, COR.barraTexto)
  texto(gc, "Teste de pendencias", 6, 17)
  fonte(gc, "r", 9)
  local yb = 42
  for i = 1, #linhas do
    cor(gc, linhas[i][2])
    texto(gc, linhas[i][1], 6, yb)
    yb = yb + 18
  end
end
