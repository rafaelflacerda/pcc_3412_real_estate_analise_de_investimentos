platform.apiLevel = '2.0'

-- Bloco 4: receita de vendas (comercializacao)
-- Telas: Geral; modo 1: Preparo e pp&m geral, Lote l e Lote l - parcelas;
-- modo 2, forma 2: ROL - parcelas; Resultado.
-- Enter valida, le o N do Bloco 2 (ci_qtd_periodos, ci_meses), chama
-- pcc3412\ci_dist e pcc3412\cv_imp e grava as listas cv_*.
-- Campo vazio vale o padrao mostrado entre parenteses. Percentuais em decimal.

local COR = {
  fundo = {40, 42, 54},
  foco = {53, 55, 71},
  selecao = {68, 71, 90},
  texto = {248, 248, 242},
  rotulo = {189, 147, 249},
  destaque = {139, 233, 253},
  ok = {80, 250, 123},
  aviso = {255, 184, 108},
  falha = {255, 85, 85},
  ajuda = {98, 114, 164},
  contorno = {68, 71, 90},
  barraTexto = {139, 233, 253},
}

-- distancia do topo do texto ate a base, por tamanho (.claude/rules/lua.md)
local RECUO = {[7] = 10, [9] = 13, [10] = 15}
local recuo = 13

local ARR_AJUDA = "metodo(0 exato,1 cima,2 baixo,3 prox),multiplo,ajuste(1/0)"
local MODO_AJUDA = "1 igual, 2 percentual, 3 valores por periodo"

-- campos digitados (texto), por chave; vazio = padrao
local val = {}

local tela = 1
local campo = 1
local substituir = true
local msg = nil
local resultado = nil

local function v(k)
  return val[k] or ""
end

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

-- inteiro sem casas; com decimais, duas casas
local function numTela(x)
  if x == math.floor(x) then
    return fmt(x)
  end
  return duas(x)
end

-- telas e campos -------------------------------------------------------

-- numero simples digitado no campo (so para decidir o que a tela mostra)
local function num(k)
  local s = string.gsub(v(k), " ", "")
  return tonumber(s)
end

-- campo preenchido e diferente de 0
local function temValor(k)
  local s = string.gsub(v(k), " ", "")
  return s ~= "" and tonumber(s) ~= 0
end

local function tipoAtivo(k)
  local t = num(k)
  return t == 1 or t == 2
end

local function qtdLotes()
  local q = num("lotes")
  if q == nil or q ~= math.floor(q) or q < 1 then
    return 1
  end
  if q > 4 then
    return 4
  end
  return q
end

local function listaTelas()
  local t = {{tipo = "geral", titulo = "Bloco 4 - Geral"}}
  if num("modo") == 2 then
    if num("forma") == 2 then
      t[#t + 1] = {tipo = "parcelas", l = 0, titulo = "ROL - parcelas"}
    end
  else
    t[#t + 1] = {tipo = "contas", titulo = "Preparo e pp&m geral"}
    for l = 1, qtdLotes() do
      local s = tostring(l)
      local nome = v("nome" .. s)
      if nome == "" then
        nome = "lote " .. s
      end
      t[#t + 1] = {tipo = "lote", l = l, titulo = "Lote " .. s .. " - " .. nome}
      t[#t + 1] = {tipo = "parcelas", l = l, titulo = "Lote " .. s .. " - parcelas"}
    end
  end
  t[#t + 1] = {tipo = "resultado", titulo = "Resultado"}
  return t
end

local function linhaY(r)
  return 26 + (r - 1) * 22
end

-- cada campo: chave em val, rotulo e sua posicao x, campo em x com largura w
-- (nil = ate a borda), linha r, padrao, ajuda e se esta ativo
local function campoNovo(lista, k, rot, rx, x, w, r, pad, ajuda, ativo)
  lista[#lista + 1] = {k = k, rot = rot, rx = rx, x = x, w = w, y = linhaY(r), pad = pad, ajuda = ajuda, ativo = ativo}
end

local function rotuloParam(kmodo)
  local m = num(kmodo)
  if m == 2 then
    return "Percent."
  end
  if m == 3 then
    return "Valores"
  end
  return "Param."
end

-- linha A de um item com valor ou %: [X | Modo | Arred.]
local function linhaA3(lista, r, kx, rot, padx, ajx, kmodo, karr, nome, ativoX, ativo)
  campoNovo(lista, kx, rot, 6, 40, 70, r, padx, ajx, ativoX)
  campoNovo(lista, kmodo, "Modo", 116, 148, 22, r, nil, nome .. ": " .. MODO_AJUDA, ativo)
  campoNovo(lista, karr, "Arred.", 176, 214, nil, r, "(1,1,1)", "arred.: " .. ARR_AJUDA, ativo)
end

-- linha A de um item com tipo: [Tipo | Valor | Modo | Arr.]
local function linhaA4(lista, r, kt, rott, ajt, kv, rotv, ajv, kmodo, karr, nome, ativo)
  campoNovo(lista, kt, rott, 6, 40, 20, r, "(0)", ajt, true)
  campoNovo(lista, kv, rotv, 66, 98, 52, r, nil, ajv, ativo)
  campoNovo(lista, kmodo, "Modo", 156, 188, 20, r, nil, nome .. ": " .. MODO_AJUDA, ativo)
  campoNovo(lista, karr, "Arr.", 214, 238, nil, r, "(1,1,1)", "arred.: " .. ARR_AJUDA, ativo)
end

-- linha B de um item: [Meses | Param.]
local function linhaB(lista, r, km, kp, kmodo, nome, ativo)
  campoNovo(lista, km, "Meses", 6, 40, 108, r, nil, nome .. ": meses separados por virgula, ex. 6,7,8,9", ativo)
  local m = num(kmodo)
  local aj = nome .. ": um percentual (decimal) por mes"
  if m == 3 then
    aj = nome .. ": um valor por mes"
  end
  campoNovo(lista, kp, rotuloParam(kmodo), 156, 200, nil, r, nil, aj, ativo and (m == 2 or m == 3))
end

local function camposGeral()
  local lista = {}
  local m2 = num("modo") == 2
  campoNovo(lista, "modo", "Modo", 6, 40, 22, 1, nil, "1 detalhado (lotes), 2 ROL informada", true)
  campoNovo(lista, "forma", "Forma", 70, 104, 22, 1, nil, "ROL: 1 mes a mes, 2 total e parcelas", m2)
  if m2 then
    if num("forma") == 2 then
      campoNovo(lista, "roltot", "Total", 6, 40, 80, 2, nil, "total da ROL, R$ mil da moeda da base", true)
      campoNovo(lista, "rolparc", "Parc.", 128, 160, 22, 2, nil, "numero de parcelas da ROL, 1 a 3", true)
    else
      campoNovo(lista, "rol", "ROL", 6, 40, nil, 2, nil, "ROL mes a mes: N valores separados por virgula", true)
    end
  else
    campoNovo(lista, "imp", "Impostos", 6, 60, 60, 2, nil, "% sobre a receita, decimal (ex. 0.04)", true)
    campoNovo(lista, "arrimp", "Arr. imp.", 128, 180, nil, 2, "(1,1,1)", "impostos: " .. ARR_AJUDA, true)
    campoNovo(lista, "lotes", "Lotes", 6, 40, 22, 3, nil, "numero de lotes, 1 a 4", true)
    campoNovo(lista, "precotot", "Preco tot.", 70, 124, 70, 3, "(opcional)", "preco total do empreendimento (lotes na forma 3)", true)
    campoNovo(lista, "unid", "Unid.", 200, 230, nil, 3, "(opcional)", "total de unidades (confere os lotes na forma 2)", true)
  end
  return lista
end

local function camposContas()
  local lista = {}
  local tp = temValor("prep")
  linhaA3(lista, 1, "prep", "Prep.", "(0)", "preparo: total, R$ mil da moeda da base; 0 nao tem",
    "prepmodo", "preparr", "preparo", true, tp)
  linhaB(lista, 2, "prepmeses", "prepparam", "prepmodo", "preparo", tp)
  local tg = tipoAtivo("ppmg")
  linhaA4(lista, 3, "ppmg", "pp&m", "pp&m geral: 0 nao tem, 1 valor, 2 % da RBV",
    "ppmgv", "Valor", "pp&m geral: valor (tipo 1) ou % da RBV, decimal (tipo 2)",
    "ppmgmodo", "ppmgarr", "pp&m geral", tg)
  linhaB(lista, 4, "ppmgmeses", "ppmgparam", "ppmgmodo", "pp&m geral", tg)
  return lista
end

local function camposLote(l)
  local lista = {}
  local s = tostring(l)
  campoNovo(lista, "nome" .. s, "Nome", 6, 40, 110, 1, "(lote " .. s .. ")", "nome do lote (ex. lancamento)", true)
  campoNovo(lista, "forma" .. s, "Forma", 158, 192, 20, 1, nil, "preco: 1 valor, 2 unid. x unit., 3 % unid. x preco tot.", true)
  campoNovo(lista, "parc" .. s, "Parc.", 220, 252, nil, 1, nil, "numero de parcelas de recebimento, 1 a 3", true)
  campoNovo(lista, "valor" .. s, "Valor", 6, 40, 80, 2, nil, "forma 1 valor; 2 no de unidades; 3 % das unidades (decimal)", true)
  campoNovo(lista, "unit" .. s, "Unit.", 128, 156, 70, 2, nil, "preco unitario (forma 2), R$ mil da moeda da base", num("forma" .. s) == 2)
  campoNovo(lista, "desc" .. s, "Desc.", 234, 266, nil, 2, "(0)", "desconto sobre o preco, decimal (ex. 0.05)", true)
  local nome = "pp&m do lote " .. s
  local tp = tipoAtivo("ppm" .. s)
  linhaA4(lista, 3, "ppm" .. s, "pp&m", nome .. ": 0 nao tem, 1 valor, 2 % da RBV",
    "ppmv" .. s, "Valor", nome .. ": valor ou % da RBV (decimal)",
    "ppmmodo" .. s, "ppmarr" .. s, nome, tp)
  linhaB(lista, 4, "ppmmeses" .. s, "ppmparam" .. s, "ppmmodo" .. s, nome, tp)
  nome = "corretagem do lote " .. s
  local tc = num("cor" .. s) == 1
  linhaA4(lista, 5, "cor" .. s, "Corr.", nome .. ": 1 paga, 0 nao paga",
    "corpct" .. s, "Pct", nome .. ": % do preco com desconto, decimal",
    "cormodo" .. s, "corarr" .. s, nome, tc)
  linhaB(lista, 6, "cormeses" .. s, "corparam" .. s, "cormodo" .. s, nome, tc)
  return lista
end

-- parcelas do lote l; l = 0: parcelas da ROL
local function camposParcelas(l)
  local lista = {}
  local s = tostring(l)
  local q = num("parc" .. s)
  local base = "lote " .. s .. ", parcela "
  local ajpct = "% do preco do lote com desconto, decimal (ex. 0.15)"
  if l == 0 then
    q = num("rolparc")
    base = "ROL, parcela "
    ajpct = "% do total da ROL, decimal (ex. 0.22)"
  end
  for p = 1, 3 do
    local k = s .. "_" .. p
    local ativo = q ~= nil and p <= q
    local nome = base .. p
    linhaA3(lista, 2 * p - 1, "pct" .. k, "P" .. p .. " %", nil, nome .. ": " .. ajpct,
      "modo" .. k, "arr" .. k, nome, ativo, ativo)
    linhaB(lista, 2 * p, "meses" .. k, "param" .. k, "modo" .. k, nome, ativo)
  end
  return lista
end

local function camposDaTela(t)
  local tl = listaTelas()[t]
  if tl == nil then
    return nil
  end
  if tl.tipo == "geral" then
    return camposGeral()
  end
  if tl.tipo == "contas" then
    return camposContas()
  end
  if tl.tipo == "lote" then
    return camposLote(tl.l)
  end
  if tl.tipo == "parcelas" then
    return camposParcelas(tl.l)
  end
  return nil
end

-- indice do primeiro campo ativo; 0 se nenhum
local function primeiroAtivo(campos)
  for j = 1, #campos do
    if campos[j].ativo then
      return j
    end
  end
  return 0
end

local function irTela(t)
  local total = #listaTelas()
  if t < 1 then
    t = total
  end
  if t > total then
    t = 1
  end
  tela = t
  campo = 0
  substituir = true
  local campos = camposDaTela(tela)
  if campos ~= nil then
    campo = primeiroAtivo(campos)
  end
end

local function irChave(chave)
  local total = #listaTelas()
  for t = 1, total do
    local campos = camposDaTela(t)
    if campos ~= nil then
      for j = 1, #campos do
        if campos[j].k == chave then
          tela = t
          campo = j
          substituir = true
          return
        end
      end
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
  while c >= 1 and c <= #campos and not campos[c].ativo do
    c = c + passo
  end
  if c < 1 then
    irTela(tela - 1)
    local anteriores = camposDaTela(tela)
    if anteriores ~= nil then
      local j = #anteriores
      while j >= 1 and not anteriores[j].ativo do
        j = j - 1
      end
      campo = j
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
  if campos == nil or campos[campo] == nil or not campos[campo].ativo then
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
  val[f.k] = v(f.k) .. ch
  msg = nil
end

local function apagar()
  local f = campoAtual()
  if f == nil then
    return
  end
  substituir = false
  val[f.k] = string.sub(v(f.k), 1, -2)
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
local function lerNum(k, padrao)
  local t = string.gsub(v(k), " ", "")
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
    local x = avaliar(string.sub(resto, 1, p - 1))
    if x == nil then
      return nil
    end
    t[#t + 1] = x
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
  return type(x) == "number" and x == math.floor(x)
end

local function somaLista(t)
  local s = 0
  for j = 1, #t do
    s = s + t[j]
  end
  return s
end

-- variavel do problema (gravada pelo Bloco 2); nil se nao existir
local function ler(nome)
  local ok, x = pcall(var.recall, nome)
  if ok then
    return x
  end
  return nil
end

-- interrompe a validacao ou o calculo: mensagem e chave do campo
local function falha(m, k)
  error({m = m, k = k})
end

local function exigirNum(k, rot)
  local x = lerNum(k, nil)
  if x == nil then
    falha(rot .. ": falta valor ou valor invalido", k)
  end
  return x
end

-- percentual em decimal; podeZero aceita 0, podeUm aceita 1
local function decimal(x, rot, k, podeZero, podeUm)
  if x > 1 or (x == 1 and not podeUm) then
    falha(rot .. ": em decimal, ex. 0.04 para 4%", k)
  end
  if x < 0 or (x == 0 and not podeZero) then
    if podeZero then
      falha(rot .. ": deve ser >= 0", k)
    end
    falha(rot .. ": deve ser > 0", k)
  end
end

local function lerArr(k, rot)
  local a = lerListaPadrao(v(k), {1, 1, 1})
  if a == nil or #a ~= 3 then
    falha(rot .. ": arred. precisa de 3 numeros", k)
  end
  if a[1] ~= 0 and a[1] ~= 1 and a[1] ~= 2 and a[1] ~= 3 then
    falha(rot .. ": metodo deve ser 0, 1, 2 ou 3", k)
  end
  if a[1] ~= 0 and a[2] <= 0 then
    falha(rot .. ": multiplo deve ser > 0", k)
  end
  if a[3] ~= 0 and a[3] ~= 1 then
    falha(rot .. ": ajuste deve ser 1 (sim) ou 0 (nao)", k)
  end
  return a
end

-- item distribuido pelos meses (ci_dist), na ordem dos campos:
-- modo, arred., meses, parametros. O total entra depois (fecharDist).
local function lerDist(km, kmodo, kp, karr, rot, n)
  local it = {km = km, kp = kp, rot = rot}
  it.modo = lerNum(kmodo, nil)
  if it.modo ~= 1 and it.modo ~= 2 and it.modo ~= 3 then
    falha(rot .. ": modo deve ser 1, 2 ou 3", kmodo)
  end
  it.arr = lerArr(karr, rot)
  it.meses = lerLista(v(km))
  if it.meses == nil then
    falha(rot .. ": mes invalido na lista", km)
  end
  if #it.meses == 0 then
    falha(rot .. ": falta pelo menos um mes", km)
  end
  local visto = {}
  for j = 1, #it.meses do
    local m = it.meses[j]
    if not inteiro(m) or m < 1 or m > n then
      falha(rot .. ": mes " .. fmt(m) .. " fora de 1 a N = " .. fmt(n), km)
    end
    if visto[m] then
      falha(rot .. ": mes " .. fmt(m) .. " repetido", km)
    end
    visto[m] = true
  end
  it.par = {}
  if it.modo == 2 or it.modo == 3 then
    it.par = lerLista(v(kp))
    if it.par == nil then
      falha(rot .. ": parametro invalido", kp)
    end
    if #it.par ~= #it.meses then
      falha(rot .. ": " .. #it.par .. " parametros para " .. #it.meses .. " meses", kp)
    end
    if it.modo == 2 then
      local dif = somaLista(it.par) - 1
      if dif > 1e-9 or dif < -1e-9 then
        falha(rot .. ": soma dos percentuais = " .. fmt(100 * somaLista(it.par)) .. "%", kp)
      end
    end
  end
  return it
end

-- total do item em texto, calculado pela TI; no modo 3, confere a soma
local function fecharDist(it, totTxt)
  it.tot = totTxt
  if it.modo == 3 then
    local t = math.eval(totTxt)
    if type(t) ~= "number" then
      falha(it.rot .. ": erro no total", it.kp)
    end
    local dif = t - somaLista(it.par)
    if dif > 1e-9 or dif < -1e-9 then
      falha(it.rot .. ": total - soma dos valores = " .. fmt(dif), it.kp)
    end
  end
end

-- pp&m (geral ou do lote): tipo 0 nao tem, 1 valor, 2 % da RBV
local function lerPpm(kt, kv, km, kmodo, kp, karr, rot, n)
  local c = {valor = 0}
  c.tipo = lerNum(kt, 0)
  if c.tipo ~= 0 and c.tipo ~= 1 and c.tipo ~= 2 then
    falha(rot .. ": tipo deve ser 0, 1 ou 2", kt)
  end
  if c.tipo == 0 then
    return c
  end
  c.valor = exigirNum(kv, rot)
  if c.tipo == 1 and c.valor <= 0 then
    falha(rot .. ": valor deve ser > 0", kv)
  end
  if c.tipo == 2 then
    decimal(c.valor, rot, kv, false, false)
  end
  c.it = lerDist(km, kmodo, kp, karr, rot, n)
  return c
end

-- parcelas do lote l (l = 0: ROL); base = preco do lote ou total da ROL, em texto
local function lerParcelas(l, q, baseTxt, nomeBase, n)
  local lista = {}
  local soma = 0
  for p = 1, q do
    local k = l .. "_" .. p
    local rot = nomeBase .. " P" .. p
    local pct = exigirNum("pct" .. k, rot .. " %")
    decimal(pct, rot .. " %", "pct" .. k, false, true)
    soma = soma + pct
    local it = lerDist("meses" .. k, "modo" .. k, "param" .. k, "arr" .. k, rot, n)
    it.pct = pct
    fecharDist(it, numero(pct) .. "*(" .. baseTxt .. ")")
    lista[p] = it
  end
  local dif = soma - 1
  if dif > 1e-9 or dif < -1e-9 then
    falha(nomeBase .. ": % das parcelas somam " .. fmt(100 * soma) .. "%", "pct" .. l .. "_1")
  end
  return lista
end

local function lerLote(l, d, n)
  local s = tostring(l)
  local rot = "Lote " .. s
  local L = {}
  L.nome = v("nome" .. s)
  if L.nome == "" then
    L.nome = "lote " .. s
  end
  L.forma = lerNum("forma" .. s, nil)
  if L.forma ~= 1 and L.forma ~= 2 and L.forma ~= 3 then
    falha(rot .. ": forma deve ser 1, 2 ou 3", "forma" .. s)
  end
  L.parc = lerNum("parc" .. s, nil)
  if not inteiro(L.parc) or L.parc < 1 or L.parc > 3 then
    falha(rot .. ": Parc. deve ser inteiro de 1 a 3", "parc" .. s)
  end
  L.valor = exigirNum("valor" .. s, rot .. " valor")
  L.unit = 0
  if L.forma == 1 then
    if L.valor <= 0 then
      falha(rot .. ": valor deve ser > 0", "valor" .. s)
    end
    L.bruto = numero(L.valor)
  elseif L.forma == 2 then
    if not inteiro(L.valor) or L.valor <= 0 then
      falha(rot .. ": unidades, inteiro > 0", "valor" .. s)
    end
    L.unit = exigirNum("unit" .. s, rot .. " preco unit.")
    if L.unit <= 0 then
      falha(rot .. ": preco unit. deve ser > 0", "unit" .. s)
    end
    L.bruto = numero(L.valor) .. "*" .. numero(L.unit)
  else
    decimal(L.valor, rot .. " % das unidades", "valor" .. s, false, true)
    if d.precotot <= 0 then
      falha(rot .. ": forma 3 exige Preco tot.", "precotot")
    end
    L.bruto = numero(L.valor) .. "*" .. numero(d.precotot)
  end
  L.desc = lerNum("desc" .. s, 0)
  if L.desc == nil then
    falha(rot .. ": desconto invalido", "desc" .. s)
  end
  decimal(L.desc, rot .. " desconto", "desc" .. s, true, false)
  L.preco = "(" .. L.bruto .. ")*(1-" .. numero(L.desc) .. ")"

  L.ppm = lerPpm("ppm" .. s, "ppmv" .. s, "ppmmeses" .. s, "ppmmodo" .. s, "ppmparam" .. s,
    "ppmarr" .. s, "pp&m do lote " .. s, n)

  L.cor = lerNum("cor" .. s, 0)
  if L.cor ~= 0 and L.cor ~= 1 then
    falha(rot .. ": Corr. deve ser 1 (paga) ou 0 (nao paga)", "cor" .. s)
  end
  L.corpct = 0
  if L.cor == 1 then
    L.corpct = exigirNum("corpct" .. s, rot .. " corretagem")
    decimal(L.corpct, rot .. " corretagem", "corpct" .. s, false, false)
    L.corit = lerDist("cormeses" .. s, "cormodo" .. s, "corparam" .. s, "corarr" .. s,
      "Corretagem do lote " .. s, n)
    fecharDist(L.corit, numero(L.corpct) .. "*(" .. L.preco .. ")")
  end

  L.parcs = lerParcelas(l, L.parc, L.preco, rot, n)
  return L
end

-- validacoes, na ordem dos campos; na primeira falha, interrompe (falha)
local function validar()
  local d = {}
  local n = ler("ci_qtd_periodos")
  local cm = ler("ci_meses")
  if not inteiro(n) or n < 1 or type(cm) ~= "table" or #cm ~= n then
    falha("Calcule o Bloco 2 antes (ci_qtd_periodos, ci_meses)", "modo")
  end
  d.n = n

  d.modo = lerNum("modo", nil)
  if d.modo ~= 1 and d.modo ~= 2 then
    falha("Modo deve ser 1 ou 2", "modo")
  end

  if d.modo == 2 then
    d.forma = lerNum("forma", nil)
    if d.forma ~= 1 and d.forma ~= 2 then
      falha("Forma deve ser 1 (mes a mes) ou 2 (total e parcelas)", "forma")
    end
    if d.forma == 1 then
      d.rol = lerLista(v("rol"))
      if d.rol == nil then
        falha("ROL: valor invalido na lista", "rol")
      end
      if #d.rol ~= n then
        falha("ROL: " .. #d.rol .. " valores para N = " .. fmt(n), "rol")
      end
    else
      d.roltot = exigirNum("roltot", "Total da ROL")
      if d.roltot <= 0 then
        falha("Total da ROL deve ser > 0", "roltot")
      end
      d.rolparc = lerNum("rolparc", nil)
      if not inteiro(d.rolparc) or d.rolparc < 1 or d.rolparc > 3 then
        falha("Parc. da ROL deve ser inteiro de 1 a 3", "rolparc")
      end
      d.rolp = lerParcelas(0, d.rolparc, numero(d.roltot), "ROL", n)
    end
    return d
  end

  d.imp = exigirNum("imp", "Impostos")
  decimal(d.imp, "Impostos", "imp", true, false)
  d.arrimp = lerArr("arrimp", "Impostos")
  d.lotes = lerNum("lotes", nil)
  if not inteiro(d.lotes) or d.lotes < 1 or d.lotes > 4 then
    falha("Lotes deve ser inteiro de 1 a 4", "lotes")
  end
  d.precotot = lerNum("precotot", 0)
  if d.precotot == nil or d.precotot < 0 then
    falha("Preco tot.: vazio ou valor > 0", "precotot")
  end
  d.unid = lerNum("unid", 0)
  if not inteiro(d.unid) or d.unid < 0 then
    falha("Unid.: vazio ou inteiro > 0", "unid")
  end

  d.prep = lerNum("prep", 0)
  if d.prep == nil or d.prep < 0 then
    falha("Preparo: total deve ser >= 0", "prep")
  end
  if d.prep > 0 then
    d.prepit = lerDist("prepmeses", "prepmodo", "prepparam", "preparr", "Preparo", n)
    fecharDist(d.prepit, numero(d.prep))
  end
  d.ppmg = lerPpm("ppmg", "ppmgv", "ppmgmeses", "ppmgmodo", "ppmgparam", "ppmgarr", "pp&m geral", n)

  d.lote = {}
  local brutos = {}
  local soma2 = 0
  local tem2 = false
  local soma3 = 0
  local chave3 = nil
  for l = 1, d.lotes do
    local L = lerLote(l, d, n)
    if L.forma == 2 then
      tem2 = true
      soma2 = soma2 + L.valor
    end
    if L.forma == 3 then
      soma3 = soma3 + L.valor
      if chave3 == nil then
        chave3 = "valor" .. l
      end
    end
    brutos[l] = "(" .. L.bruto .. ")"
    d.lote[l] = L
  end
  if chave3 ~= nil then
    local dif = soma3 - 1
    if dif > 1e-9 or dif < -1e-9 then
      falha("Lotes na forma 3: % das unidades somam " .. fmt(100 * soma3) .. "%", chave3)
    end
  end
  if tem2 and d.unid > 0 and soma2 ~= d.unid then
    falha("Lotes na forma 2: " .. fmt(soma2) .. " unidades; Unid. = " .. fmt(d.unid), "unid")
  end

  -- RBV = soma dos precos sem desconto; pp&m tipo 2 usa a RBV
  d.rbvTxt = table.concat(brutos, "+")
  local function fecharPpm(c)
    if c.tipo == 1 then
      fecharDist(c.it, numero(c.valor))
    elseif c.tipo == 2 then
      fecharDist(c.it, numero(c.valor) .. "*(" .. d.rbvTxt .. ")")
    end
  end
  fecharPpm(d.ppmg)
  for l = 1, d.lotes do
    fecharPpm(d.lote[l].ppm)
  end
  return d
end

-- calculo --------------------------------------------------------------

local function zeros(n)
  local t = {}
  for j = 1, n do
    t[j] = 0
  end
  return t
end

local function somar(a, b)
  local t = {}
  for j = 1, #a do
    t[j] = a[j] + b[j]
  end
  return t
end

-- coluna do item pelo ci_dist; receita = true troca o sinal (positiva)
-- item com um so mes: metodo 0, o mes recebe o total
local function dist(it, n, receita)
  local met = it.arr[1]
  if #it.meses == 1 then
    met = 0
  end
  local dpar = {}
  for j = 1, #it.par do
    dpar[j] = numero(it.par[j])
  end
  local expr = "pcc3412\\ci_dist(" .. it.tot .. "," .. listaExpr(it.meses) .. "," .. numero(it.modo)
    .. ",{" .. table.concat(dpar, ",") .. "}," .. numero(n) .. "," .. numero(met)
    .. "," .. numero(it.arr[2]) .. "," .. numero(it.arr[3]) .. ")"
  local res, cod = math.eval(expr)
  if type(res) ~= "table" or #res ~= n then
    falha(it.rot .. ": erro no ci_dist, codigo " .. tostring(cod), it.km)
  end
  local t = {}
  for j = 1, n do
    if receita then
      t[j] = 0 - res[j]
    else
      t[j] = 0 + res[j]
    end
  end
  return t
end

local function avaliarExpr(expr, m, k)
  local r = math.eval(expr)
  if type(r) ~= "number" then
    falha(m, k)
  end
  return r
end

local ROT_DET = {"preparo", "pp&m geral"}
for l = 1, 4 do
  local s = "L" .. l .. " "
  ROT_DET[#ROT_DET + 1] = s .. "parcela 1"
  ROT_DET[#ROT_DET + 1] = s .. "parcela 2"
  ROT_DET[#ROT_DET + 1] = s .. "parcela 3"
  ROT_DET[#ROT_DET + 1] = s .. "receita"
  ROT_DET[#ROT_DET + 1] = s .. "pp&m"
  ROT_DET[#ROT_DET + 1] = s .. "corretagem"
end
ROT_DET[#ROT_DET + 1] = "receita total"
ROT_DET[#ROT_DET + 1] = "fluxo das vendas"
ROT_DET[#ROT_DET + 1] = "impostos"
ROT_DET[#ROT_DET + 1] = "ROL parcela 1"
ROT_DET[#ROT_DET + 1] = "ROL parcela 2"
ROT_DET[#ROT_DET + 1] = "ROL parcela 3"
ROT_DET[#ROT_DET + 1] = "depois de impostos"

local function calcularTudo()
  local d = validar()
  local n = d.n
  local Z = zeros(n)
  local o = {prep = Z, ppmg = Z, receita = Z, fluxo = Z, imp = Z, liq = Z, ppmtot = Z, cortot = Z}
  o.rec = {}
  o.rlote = {}
  o.ppm = {}
  o.cor = {}
  o.preco = {}
  o.rol = {Z, Z, Z}
  for l = 1, 4 do
    o.rec[l] = {Z, Z, Z}
    o.rlote[l] = Z
    o.ppm[l] = Z
    o.cor[l] = Z
    o.preco[l] = 0
  end
  local rbv = 0
  local nomes = {"-", "-", "-", "-"}

  if d.modo == 1 then
    rbv = avaliarExpr(d.rbvTxt, "Erro no calculo da RBV", "valor1")
    if d.prepit ~= nil then
      o.prep = dist(d.prepit, n, false)
    end
    if d.ppmg.tipo ~= 0 then
      o.ppmg = dist(d.ppmg.it, n, false)
    end
    o.ppmtot = o.ppmg
    for l = 1, d.lotes do
      local L = d.lote[l]
      nomes[l] = L.nome
      o.preco[l] = avaliarExpr(L.preco, "Lote " .. l .. ": erro no preco", "valor" .. l)
      for p = 1, L.parc do
        o.rec[l][p] = dist(L.parcs[p], n, true)
        o.rlote[l] = somar(o.rlote[l], o.rec[l][p])
      end
      if L.ppm.tipo ~= 0 then
        o.ppm[l] = dist(L.ppm.it, n, false)
      end
      if L.cor == 1 then
        o.cor[l] = dist(L.corit, n, false)
      end
      o.receita = somar(o.receita, o.rlote[l])
      o.ppmtot = somar(o.ppmtot, o.ppm[l])
      o.cortot = somar(o.cortot, o.cor[l])
    end
    o.fluxo = somar(somar(somar(o.receita, o.prep), o.ppmtot), o.cortot)
    local expr = "pcc3412\\cv_imp(" .. listaExpr(o.receita) .. "," .. numero(d.imp) .. ","
      .. numero(d.arrimp[1]) .. "," .. numero(d.arrimp[2]) .. "," .. numero(d.arrimp[3]) .. ")"
    local r, cod = math.eval(expr)
    if type(r) ~= "table" or #r ~= n then
      falha("Erro no cv_imp, codigo " .. tostring(cod), "imp")
    end
    local imp = {}
    for j = 1, n do
      imp[j] = 0 + r[j]
    end
    o.imp = imp
    o.liq = somar(o.fluxo, o.imp)
  elseif d.forma == 1 then
    o.liq = d.rol
  else
    for p = 1, d.rolparc do
      o.rol[p] = dist(d.rolp[p], n, true)
      o.liq = somar(o.liq, o.rol[p])
    end
  end

  -- TOTAL e %: detalhe (33 colunas) e quadro (9 colunas)
  local totLiq = somaLista(o.liq)
  local function pct(x)
    if totLiq == 0 then
      return 0
    end
    return 100 * x / totLiq
  end
  local det = {o.prep, o.ppmg}
  for l = 1, 4 do
    det[#det + 1] = o.rec[l][1]
    det[#det + 1] = o.rec[l][2]
    det[#det + 1] = o.rec[l][3]
    det[#det + 1] = o.rlote[l]
    det[#det + 1] = o.ppm[l]
    det[#det + 1] = o.cor[l]
  end
  det[#det + 1] = o.receita
  det[#det + 1] = o.fluxo
  det[#det + 1] = o.imp
  det[#det + 1] = o.rol[1]
  det[#det + 1] = o.rol[2]
  det[#det + 1] = o.rol[3]
  det[#det + 1] = o.liq
  local detTot = {}
  local detPerc = {}
  for k = 1, #det do
    detTot[k] = somaLista(det[k])
    detPerc[k] = pct(detTot[k])
  end
  local qd = {o.prep, o.ppmtot, o.rlote[1], o.rlote[2], o.rlote[3], o.rlote[4], o.cortot, o.imp, o.liq}
  local qdRot = {"preparo", "pp&m"}
  for l = 1, 4 do
    qdRot[#qdRot + 1] = "L" .. l .. " " .. nomes[l]
  end
  qdRot[#qdRot + 1] = "corretagem"
  qdRot[#qdRot + 1] = "impostos"
  qdRot[#qdRot + 1] = "depois de impostos"
  local qdTot = {}
  local qdPerc = {}
  for k = 1, #qd do
    qdTot[k] = somaLista(qd[k])
    qdPerc[k] = pct(qdTot[k])
  end

  -- gravacao: saidas primeiro, depois entradas; anota as que falharem
  local falhas = {}
  local function gravar(nome, valor)
    if var.store(nome, valor) ~= nil then
      falhas[#falhas + 1] = nome
    end
  end
  local function gravarDist(pre, suf, it)
    gravar(pre .. "mes" .. suf, it.meses)
    gravar(pre .. "modo" .. suf, it.modo)
    gravar(pre .. "param" .. suf, it.par)
    gravar(pre .. "arr" .. suf, it.arr)
  end

  gravar("cv_prep_col", o.prep)
  gravar("cv_ppmg_col", o.ppmg)
  for l = 1, 4 do
    gravar("cv_preco_" .. l, o.preco[l])
    for p = 1, 3 do
      gravar("cv_rec_" .. l .. "_" .. p, o.rec[l][p])
    end
    gravar("cv_rlote_" .. l, o.rlote[l])
    gravar("cv_ppm_col_" .. l, o.ppm[l])
    gravar("cv_cor_col_" .. l, o.cor[l])
  end
  gravar("cv_rbv", rbv)
  gravar("cv_receita", o.receita)
  gravar("cv_fluxo", o.fluxo)
  gravar("cv_imp_col", o.imp)
  for p = 1, 3 do
    gravar("cv_rol_col_" .. p, o.rol[p])
  end
  gravar("cv_rec_liq", o.liq)
  gravar("cv_ppm_tot", o.ppmtot)
  gravar("cv_cor_tot", o.cortot)
  gravar("cv_rotulos", ROT_DET)
  gravar("cv_totais", detTot)
  gravar("cv_perc", detPerc)
  gravar("cv_q_rotulos", qdRot)
  gravar("cv_q_totais", qdTot)
  gravar("cv_q_perc", qdPerc)

  gravar("cv_modo", d.modo)
  if d.modo == 2 then
    gravar("cv_rol_forma", d.forma)
    if d.forma == 1 then
      gravar("cv_rol", d.rol)
    else
      gravar("cv_rol_total", d.roltot)
      gravar("cv_rol_qtd_parc", d.rolparc)
      for p = 1, d.rolparc do
        gravar("cv_rol_pct_" .. p, d.rolp[p].pct)
        gravarDist("cv_rol_", "_" .. p, d.rolp[p])
      end
    end
  else
    gravar("cv_qtd_lotes", d.lotes)
    gravar("cv_preco_total", d.precotot)
    gravar("cv_qtd_unid", d.unid)
    gravar("cv_imp_pct", d.imp)
    gravar("cv_imp_arr", d.arrimp)
    gravar("cv_prep_total", d.prep)
    if d.prepit ~= nil then
      gravarDist("cv_prep_", "", d.prepit)
    end
    gravar("cv_ppmg_tipo", d.ppmg.tipo)
    gravar("cv_ppmg_valor", d.ppmg.valor)
    if d.ppmg.tipo ~= 0 then
      gravarDist("cv_ppmg_", "", d.ppmg.it)
    end
    for l = 1, d.lotes do
      local L = d.lote[l]
      local s = "_" .. l
      gravar("cv_nome" .. s, L.nome)
      gravar("cv_forma" .. s, L.forma)
      gravar("cv_valor" .. s, L.valor)
      gravar("cv_unit" .. s, L.unit)
      gravar("cv_desc" .. s, L.desc)
      gravar("cv_qtd_parc" .. s, L.parc)
      gravar("cv_ppm_tipo" .. s, L.ppm.tipo)
      gravar("cv_ppm_valor" .. s, L.ppm.valor)
      if L.ppm.tipo ~= 0 then
        gravarDist("cv_ppm_", s, L.ppm.it)
      end
      gravar("cv_cor_tem" .. s, L.cor)
      gravar("cv_cor_pct" .. s, L.corpct)
      if L.cor == 1 then
        gravarDist("cv_cor_", s, L.corit)
      end
      for p = 1, L.parc do
        local sp = s .. "_" .. p
        gravar("cv_pct" .. sp, L.parcs[p].pct)
        gravarDist("cv_", sp, L.parcs[p])
      end
    end
  end

  -- tela Resultado
  local linhas = {}
  local cab
  if d.modo == 1 then
    cab = "N = " .. fmt(n) .. "   RBV = " .. numTela(rbv) .. "   R$ mil base"
    for l = 1, d.lotes do
      linhas[#linhas + 1] = {"L" .. l .. " " .. nomes[l], qdTot[2 + l], qdPerc[2 + l]}
    end
    linhas[#linhas + 1] = {"Preparo", qdTot[1], qdPerc[1]}
    linhas[#linhas + 1] = {"pp&m", qdTot[2], qdPerc[2]}
    linhas[#linhas + 1] = {"Corretagem", qdTot[7], qdPerc[7]}
    linhas[#linhas + 1] = {"Fluxo das vendas", detTot[28], detPerc[28]}
    linhas[#linhas + 1] = {"Impostos", qdTot[8], qdPerc[8]}
  else
    cab = "N = " .. fmt(n) .. "   ROL = " .. numTela(totLiq) .. "   R$ mil base"
    if d.forma == 2 then
      for p = 1, d.rolparc do
        linhas[#linhas + 1] = {"ROL parcela " .. p, detTot[29 + p], detPerc[29 + p]}
      end
    end
  end
  linhas[#linhas + 1] = {"Depois de impostos", totLiq, pct(totLiq)}
  resultado = {cab = cab, linhas = linhas}

  irTela(#listaTelas())
  if #falhas > 0 then
    local mostra = {}
    for k = 1, #falhas do
      if k <= 6 then
        mostra[k] = falhas[k]
      end
    end
    local s = "Nao gravou (" .. #falhas .. "): " .. table.concat(mostra, ", ")
    if #falhas > 6 then
      s = s .. ", ..."
    end
    msg = {s, COR.falha}
  elseif totLiq == 0 then
    msg = {"Calculado e gravado; TOTAL depois de impostos = 0: % = 0", COR.aviso}
  else
    msg = {"Calculado. Listas cv_* gravadas.", COR.ok}
  end
end

local function calcular()
  local ok, r = pcall(calcularTudo)
  if not ok then
    if type(r) == "table" then
      irChave(r.k)
      msg = {r.m, COR.falha}
    else
      msg = {"ERRO Lua: " .. tostring(r), COR.falha}
    end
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
  local s = cortar(gc, v(f.k), larg - 10, temFoco)
  local ls = gc:getStringWidth(s)
  if s == "" and f.pad ~= nil then
    cor(gc, COR.ajuda)
    texto(gc, cortar(gc, f.pad, larg - 12, false), x0 + 8, y0 + 15)
  end
  if temFoco and substituir and s ~= "" then
    cor(gc, COR.selecao)
    gc:fillRect(x0 + 3, y0 + 3, ls + 2, 13)
  end
  if f.ativo then
    cor(gc, COR.texto)
  else
    cor(gc, COR.ajuda)
  end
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
    if f.ativo then
      cor(gc, COR.rotulo)
    else
      cor(gc, COR.ajuda)
    end
    texto(gc, f.rot, f.rx, f.y + 15)
    desenharCampo(gc, w, f, k == campo and f.ativo)
  end
end

local function desenharResultado(gc, w)
  fonte(gc, "r", 9)
  if resultado == nil then
    cor(gc, COR.texto)
    texto(gc, "Enter: calcula e grava as listas cv_*", 6, 42)
    return
  end
  local xTot = w - 76
  local xPerc = w - 6
  local function direita(s, x, yb)
    texto(gc, s, x - gc:getStringWidth(s), yb)
  end
  cor(gc, COR.texto)
  texto(gc, cortar(gc, resultado.cab, w - 12, false), 6, 38)
  cor(gc, COR.rotulo)
  direita("TOTAL", xTot, 52)
  direita("%", xPerc, 52)
  for k = 1, #resultado.linhas do
    local li = resultado.linhas[k]
    local yb = 52 + 12 * k
    cor(gc, COR.rotulo)
    texto(gc, cortar(gc, li[1], xTot - 70, false), 6, yb)
    cor(gc, COR.texto)
    direita(numTela(li[2]), xTot, yb)
    direita(duas(li[3]) .. "%", xPerc, yb)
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

  local telas = listaTelas()
  if tela > #telas then
    tela = #telas
  end

  cor(gc, COR.fundo)
  gc:fillRect(0, 0, w, h)

  -- barra de titulo e posicao da tela
  cor(gc, COR.selecao)
  gc:fillRect(0, 0, w, 22)
  local pos = tela .. "/" .. #telas
  fonte(gc, "r", 9)
  local lpos = gc:getStringWidth(pos)
  cor(gc, COR.destaque)
  texto(gc, pos, w - 6 - lpos, 16)
  fonte(gc, "b", 10)
  cor(gc, COR.barraTexto)
  texto(gc, cortar(gc, telas[tela].titulo, w - 24 - lpos, false), 6, 17)

  -- conteudo da tela
  local campos = camposDaTela(tela)
  if campos ~= nil and (campos[campo] == nil or not campos[campo].ativo) then
    campo = primeiroAtivo(campos)
  end
  local ajuda = ""
  if campos ~= nil then
    desenharCampos(gc, w, campos)
    if campo > 0 then
      ajuda = campos[campo].ajuda
    else
      ajuda = "Sem campos ativos: defina Parc. (no lote ou na ROL)"
    end
  else
    desenharResultado(gc, w)
  end

  -- no Resultado calculado, as linhas ocupam a parte de baixo
  if campos ~= nil or resultado == nil then
    fonte(gc, "r", 7)
    cor(gc, COR.texto)
    texto(gc, cortar(gc, ajuda, w - 12, false), 6, 172)
    cor(gc, COR.ajuda)
    texto(gc, "Tab/setas: campo   <- ->: tela   Enter: calcular", 6, 184)
  end

  if msg ~= nil then
    desenharMensagem(gc, w, h)
  end
end
