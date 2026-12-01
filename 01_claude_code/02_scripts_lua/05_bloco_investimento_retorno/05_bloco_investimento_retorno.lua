platform.apiLevel = '2.0'

-- Bloco 5: investimento x retorno, TIR, IPronto e TRR
-- Telas: Entradas; Resultado; Limite (so com limite > 0).
-- Enter valida, monta os movimentos (Blocos 2, 3 e 4 ou lista digitada),
-- chama pcc3412\iv_col, iv_ipr e iv_tir e grava as listas iv_*.
-- Valores em R$ mil da moeda da base; taxas em % ao ano, efetivas, acima do Ipca.
-- Negativos vao ao math.eval como (0-x).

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

local ROTULOS = {"investimento", "retorno", "resultado", "TIR % a.a.", "TC % a.a.",
  "IPronto", "TRR % a.a.", "limite", "desembolso", "adicionais", "pago a fonte",
  "retorno empresa", "TIR fonte % a.a.", "TIR empresa % a.a."}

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

-- arredondado para inteiro (IPronto na tela, como na p. 113)
local function inteiroTela(x)
  return fmt(math.floor(x + 0.5 + 1e-9))
end

local function taxaTela(x)
  return duas(x) .. "% a.a."
end

-- telas e campos -------------------------------------------------------

-- numero simples digitado no campo (so para decidir o que a tela mostra)
local function num(k)
  local s = string.gsub(v(k), " ", "")
  return tonumber(s)
end

local function limiteAtivo()
  local l = num("limite")
  return l ~= nil and l > 0
end

local function listaTelas()
  local t = {{tipo = "entradas", titulo = "Bloco 5 - Entradas"}, {tipo = "resultado", titulo = "Resultado"}}
  if limiteAtivo() then
    t[#t + 1] = {tipo = "limite", titulo = "Limite"}
  end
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

local function camposEntradas()
  local lista = {}
  local lim = limiteAtivo()
  local sol = num("solucao")
  campoNovo(lista, "origem", "Origem", 6, 50, 22, 1, nil,
    "1 financ. (fp_total_base+cv_rec_liq), 2 puro (ci_soma+cv_rec_liq), 3 lista", true)
  campoNovo(lista, "tc", "TC %", 84, 114, nil, 1, nil,
    "TC: % ao ano, efetiva, depois de impostos, acima do Ipca (ex. 5.8612)", true)
  campoNovo(lista, "mov", "Movim.", 6, 50, nil, 2, nil,
    "N valores separados por virgula, R$ mil da base; saida de caixa com -", num("origem") == 3)
  campoNovo(lista, "limite", "Limite", 6, 50, 80, 3, "(sem)",
    "limite de investimento, R$ mil da base; vazio ou 0 = sem quadro do limite", true)
  campoNovo(lista, "solucao", "Solucao", 140, 186, 22, 3, "(0)",
    "0 nenhuma, 1 parceria na SPE, 2 financ. capital de giro", lim)
  campoNovo(lista, "fonte", "Fonte %", 6, 50, 80, 4, nil,
    "taxa da fonte adicional, % ao ano, efetiva, acima do Ipca (ex. 20)", lim and (sol == 1 or sol == 2))
  return lista
end

local function camposDaTela(t)
  local tl = listaTelas()[t]
  if tl == nil or tl.tipo ~= "entradas" then
    return nil
  end
  return camposEntradas()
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
  local campos = camposEntradas()
  for j = 1, #campos do
    if campos[j].k == chave then
      tela = 1
      campo = j
      substituir = true
      return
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

-- leitura dos campos e dos Blocos 2, 3 e 4 -------------------------------

-- numero para math.eval: negativo como (0-x), sem hifen de sinal;
-- troca o "e" da notacao cientifica (Lua API, 12.1)
local function numero(x)
  if x == 0 then
    return "0"
  end
  if x < 0 then
    return "(0-" .. numero(0 - x) .. ")"
  end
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

-- valor digitado: tonumber; expressao vai ao math.eval
-- o sinal U+2212 vira "-" (hipotese: tecla (-) do aparelho)
local function valorTexto(s)
  local t = string.gsub(s, string.uchar(0x2212), "-")
  if t == "" then
    return nil
  end
  local x = tonumber(t)
  if x ~= nil then
    return x
  end
  local r = math.eval(t)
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
  return valorTexto(t)
end

-- "a,b,c" -> tabela de numeros; se algum for invalido, nil e a posicao
local function lerLista(s)
  local t = {}
  local resto = string.gsub(s, " ", "")
  if resto == "" then
    return t, 0
  end
  resto = resto .. ","
  while resto ~= "" do
    local p = string.find(resto, ",", 1, true)
    local x = valorTexto(string.sub(resto, 1, p - 1))
    if x == nil then
      return nil, #t + 1
    end
    t[#t + 1] = x
    resto = string.sub(resto, p + 1)
  end
  return t, 0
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

-- variavel do problema (gravada por outro bloco); nil se nao existir
local function ler(nome)
  local ok, x = pcall(var.recall, nome)
  if ok then
    return x
  end
  return nil
end

-- lista do problema com n numeros; nil se nao existir ou tiver outro tamanho
local function lerListaN(nome, n)
  local x = ler(nome)
  if type(x) ~= "table" or #x ~= n then
    return nil
  end
  local t = {}
  for j = 1, n do
    if type(x[j]) ~= "number" then
      return nil
    end
    t[j] = 0 + x[j]
  end
  return t
end

-- interrompe a validacao ou o calculo: mensagem e chave do campo
local function falha(m, k)
  error({m = m, k = k})
end

-- validacoes, na ordem dos campos; na primeira falha, interrompe (falha)
local function validar()
  local d = {}
  d.origem = lerNum("origem", nil)
  if d.origem ~= 1 and d.origem ~= 2 and d.origem ~= 3 then
    falha("Origem deve ser 1, 2 ou 3", "origem")
  end
  d.chave = "origem"
  d.inf = {}
  if d.origem == 3 then
    d.chave = "mov"
    local t, pos = lerLista(v("mov"))
    if t == nil then
      falha("Movim.: valor invalido na posicao " .. pos, "mov")
    end
    if #t < 2 then
      falha("Movim.: informe pelo menos 2 valores", "mov")
    end
    d.n = #t
    d.inf = t
    d.mov = t
  else
    local n = ler("ci_qtd_periodos")
    if not inteiro(n) or n < 1 then
      falha("Calcule o Bloco 2 antes (ci_qtd_periodos)", "origem")
    end
    d.n = n
    local a
    if d.origem == 1 then
      a = lerListaN("fp_total_base", n)
      if a == nil then
        falha("Calcule o Bloco 3 antes (fp_total_base com N = " .. fmt(n) .. ")", "origem")
      end
    else
      a = lerListaN("ci_soma", n)
      if a == nil then
        falha("Calcule o Bloco 2 antes (ci_soma com N = " .. fmt(n) .. ")", "origem")
      end
    end
    local b = lerListaN("cv_rec_liq", n)
    if b == nil then
      falha("Calcule o Bloco 4 antes (cv_rec_liq com N = " .. fmt(n) .. ")", "origem")
    end
    d.mov = somar(a, b)
  end

  d.tc = lerNum("tc", nil)
  if d.tc == nil then
    falha("TC: falta valor ou valor invalido", "tc")
  end
  if d.tc <= -100 then
    falha("TC deve ser > -100", "tc")
  end

  d.limite = lerNum("limite", 0)
  if d.limite == nil or d.limite < 0 then
    falha("Limite: vazio, 0 ou valor > 0", "limite")
  end
  d.solucao = 0
  d.fonte = 0
  if d.limite > 0 then
    d.solucao = lerNum("solucao", 0)
    if d.solucao ~= 0 and d.solucao ~= 1 and d.solucao ~= 2 then
      falha("Solucao deve ser 0, 1 ou 2", "solucao")
    end
    if d.solucao > 0 then
      d.fonte = lerNum("fonte", nil)
      if d.fonte == nil then
        falha("Fonte %: falta valor ou valor invalido", "fonte")
      end
      if d.fonte <= -100 then
        falha("Fonte % deve ser > -100", "fonte")
      end
    end
  end
  return d
end

-- calculo --------------------------------------------------------------

-- chamada a biblioteca que devolve lista de n numeros
local function chamarLista(expr, n, m, k)
  local r, cod = math.eval(expr)
  if type(r) ~= "table" or #r ~= n then
    falha(m .. ", codigo " .. tostring(cod), k)
  end
  local t = {}
  for j = 1, n do
    if type(r[j]) ~= "number" then
      falha(m, k)
    end
    t[j] = 0 + r[j]
  end
  return t
end

-- chamada a biblioteca que devolve um numero; nil se falhar
local function chamarNum(expr)
  local r = math.eval(expr)
  if type(r) ~= "number" then
    return nil
  end
  return r
end

local function tirExpr(inv, rab)
  return "pcc3412\\iv_tir(" .. listaExpr(inv) .. "," .. listaExpr(rab) .. ")"
end

-- arredonda para cima; 1e-9 evita subir 5861.0000000001
local function teto(x)
  return 0 - math.floor(0 - x + 1e-9)
end

local function calcularTudo()
  local d = validar()
  local n = d.n
  local movTxt = listaExpr(d.mov)
  local col = {}
  for c = 1, 3 do
    col[c] = chamarLista("pcc3412\\iv_col(" .. movTxt .. "," .. c .. ")", n,
      "Erro no iv_col, coluna " .. c, d.chave)
  end
  local fluxo = col[1]
  local inv = col[2]
  local ret = col[3]
  local totInv = somaLista(inv)
  local totRet = somaLista(ret)
  local res = fluxo[n]
  if not (totInv > 0) then
    falha("Sem investimento (fluxo nunca negativo): TIR nao existe", d.chave)
  end
  if not (totRet < 0) then
    falha("Sem retorno: TIR nao existe", d.chave)
  end

  -- retorno em valor absoluto (positivo)
  local rab = {}
  for j = 1, n do
    rab[j] = 0 - ret[j]
  end

  local tir = chamarNum(tirExpr(inv, rab))
  if tir == nil then
    falha("TIR nao encontrada (nSolve, -0.5 a 1 ao mes)", d.chave)
  end
  local ip = chamarNum("pcc3412\\iv_ipr(" .. listaExpr(inv) .. "," .. numero(d.tc) .. ")")
  if ip == nil then
    falha("Erro no iv_ipr (IPronto)", "tc")
  end
  local ipl = zeros(n)
  ipl[1] = ip
  local trr = chamarNum(tirExpr(ipl, rab))
  if trr == nil then
    falha("TRR nao encontrada (nSolve, -0.5 a 1 ao mes)", "tc")
  end

  local fir = somar(inv, ret)
  local ipret = {}
  for j = 1, n do
    ipret[j] = rab[j]
  end
  ipret[1] = rab[1] - ip

  -- quadro do limite
  local acum = zeros(n)
  local desemb = zeros(n)
  local adic = zeros(n)
  if d.limite > 0 then
    local a = 0
    for j = 1, n do
      local livre = d.limite - a
      if livre < 0 then
        livre = 0
      end
      local ds = inv[j]
      if livre < ds then
        ds = livre
      end
      desemb[j] = ds
      adic[j] = inv[j] - ds
      a = a + inv[j]
      acum[j] = a
    end
  end
  local totDes = somaLista(desemb)
  local totAdic = somaLista(adic)
  if d.solucao > 0 and not (totAdic > 0) then
    falha("Sem investimento adicional: o limite cobre tudo (use solucao 0)", "solucao")
  end

  -- solucao para os adicionais: paga primeiro a fonte, o resto e da empresa
  local pagF = zeros(n)
  local retE = zeros(n)
  local tirF = 0
  local tirE = 0
  local okF = true
  local okE = true
  local saldo = 0
  local tomado = 0
  local mesTomada = 0
  local avisos = {}
  if d.solucao > 0 then
    local rm = (1 + d.fonte / 100) ^ (1 / 12) - 1
    local aporte = adic
    if d.solucao == 2 then
      for j = n, 1, -1 do
        if adic[j] > 0 then
          mesTomada = j
        end
      end
      tomado = totAdic
      aporte = zeros(n)
      aporte[mesTomada] = tomado
    end
    for j = 1, n do
      saldo = saldo * (1 + rm) + aporte[j]
      local pg = 0
      if rab[j] > 0 and saldo > 0 then
        pg = teto(saldo)
        if rab[j] < pg then
          pg = rab[j]
        end
        saldo = saldo - pg
        if saldo < 0 then
          saldo = 0
        end
      end
      pagF[j] = pg
      retE[j] = rab[j] - pg
    end
    tirF = chamarNum(tirExpr(aporte, pagF))
    if tirF == nil then
      tirF = 0
      okF = false
      avisos[#avisos + 1] = "TIR da fonte nao encontrada"
    end
    tirE = chamarNum(tirExpr(desemb, retE))
    if tirE == nil then
      tirE = 0
      okE = false
      avisos[#avisos + 1] = "TIR da empresa nao encontrada"
    end
    if saldo > 1e-9 then
      avisos[#avisos + 1] = "Retornos nao pagam a fonte: saldo " .. duas(saldo)
    end
  end
  local totPagF = somaLista(pagF)
  local totRetE = somaLista(retE)

  local meses = {}
  for j = 1, n do
    meses[j] = j
  end
  local valores = {totInv, totRet, res, tir, d.tc, ip, trr, d.limite, totDes, totAdic,
    totPagF, totRetE, tirF, tirE}

  -- gravacao: saidas primeiro, depois entradas; anota as que falharem
  local falhas = {}
  local function gravar(nome, valor)
    if var.store(nome, valor) ~= nil then
      falhas[#falhas + 1] = nome
    end
  end
  gravar("iv_meses", meses)
  gravar("iv_mov", d.mov)
  gravar("iv_fluxo", fluxo)
  gravar("iv_inv", inv)
  gravar("iv_ret", ret)
  gravar("iv_fluxo_ir", fir)
  gravar("iv_ip_ret", ipret)
  gravar("iv_inv_acum", acum)
  gravar("iv_desemb", desemb)
  gravar("iv_adic", adic)
  gravar("iv_aux_fonte", pagF)
  gravar("iv_aux_emp", retE)
  gravar("iv_tot_inv", totInv)
  gravar("iv_tot_ret", totRet)
  gravar("iv_resultado", res)
  gravar("iv_tir", tir)
  gravar("iv_ipronto", ip)
  gravar("iv_trr", trr)
  gravar("iv_tir_fonte", tirF)
  gravar("iv_tir_emp", tirE)
  gravar("iv_rotulos", ROTULOS)
  gravar("iv_valores", valores)

  gravar("iv_origem", d.origem)
  gravar("iv_mov_inf", d.inf)
  gravar("iv_taxa_tc", d.tc)
  gravar("iv_limite", d.limite)
  gravar("iv_solucao", d.solucao)
  gravar("iv_taxa_fonte", d.fonte)

  resultado = {n = n, origem = d.origem, tir = tir, tc = d.tc, ip = ip, trr = trr,
    totInv = totInv, totRet = totRet, res = res, limite = d.limite, totDes = totDes,
    totAdic = totAdic, solucao = d.solucao, fonte = d.fonte, tomado = tomado,
    mesTomada = mesTomada, totPagF = totPagF, totRetE = totRetE, tirF = tirF,
    tirE = tirE, okF = okF, okE = okE, saldo = saldo}

  irTela(2)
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
  elseif #avisos > 0 then
    msg = {"Gravado. " .. table.concat(avisos, "; "), COR.aviso}
  else
    msg = {"Calculado. Listas iv_* gravadas.", COR.ok}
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

local function direita(gc, s, x, yb)
  texto(gc, s, x - gc:getStringWidth(s), yb)
end

-- rotulo a esquerda e valor a direita, fonte r 9
local function linhaValor(gc, w, rot, s, yb, corValor)
  fonte(gc, "r", 9)
  cor(gc, COR.rotulo)
  texto(gc, rot, 6, yb)
  cor(gc, corValor or COR.texto)
  direita(gc, s, w - 6, yb)
end

local function semCalculo(gc, s)
  fonte(gc, "r", 9)
  cor(gc, COR.texto)
  texto(gc, s, 6, 42)
end

local function desenharResultado(gc, w)
  local r = resultado
  if r == nil then
    semCalculo(gc, "Enter: calcula e grava as listas iv_*")
    return
  end
  fonte(gc, "r", 9)
  cor(gc, COR.texto)
  texto(gc, "N = " .. fmt(r.n) .. "   origem " .. fmt(r.origem) .. "   R$ mil da base", 6, 38)
  -- TIR em destaque
  caixa(gc, 6, 44, w - 12, 24, COR.destaque, COR.foco)
  fonte(gc, "b", 10)
  cor(gc, COR.rotulo)
  texto(gc, "TIR", 12, 61)
  cor(gc, COR.destaque)
  direita(gc, taxaTela(r.tir), w - 12, 61)
  linhaValor(gc, w, "Investimento", numTela(r.totInv), 84)
  linhaValor(gc, w, "Retorno", numTela(r.totRet), 97)
  linhaValor(gc, w, "Resultado", numTela(r.res), 110)
  linhaValor(gc, w, "TC", fmt(r.tc) .. "% a.a.", 123)
  linhaValor(gc, w, "IPronto", inteiroTela(r.ip), 136)
  linhaValor(gc, w, "TRR", taxaTela(r.trr), 149)
  fonte(gc, "r", 7)
  cor(gc, COR.texto)
  texto(gc, "TIR, TC e TRR: efetivas, anuais, acima do Ipca", 6, 166)
end

local function desenharLimite(gc, w)
  local r = resultado
  if r == nil or r.limite == 0 then
    semCalculo(gc, "Enter: calcula o quadro do limite")
    return
  end
  fonte(gc, "r", 9)
  cor(gc, COR.texto)
  texto(gc, "Limite " .. numTela(r.limite) .. "   R$ mil da base", 6, 38)
  linhaValor(gc, w, "Desembolsado", numTela(r.totDes), 54)
  linhaValor(gc, w, "Adicionais", numTela(r.totAdic), 67)
  if r.solucao == 0 then
    return
  end
  local nome = "Solucao 1 - parceria na SPE"
  if r.solucao == 2 then
    nome = "Solucao 2 - financ. capital de giro"
  end
  fonte(gc, "r", 9)
  cor(gc, COR.rotulo)
  texto(gc, cortar(gc, nome .. ", fonte " .. fmt(r.fonte) .. "% a.a.", w - 12, false), 6, 84)
  local yb = 97
  if r.solucao == 2 then
    linhaValor(gc, w, "Tomado no mes " .. fmt(r.mesTomada), numTela(r.tomado), yb)
    yb = yb + 13
  end
  linhaValor(gc, w, "Pago a fonte", numTela(r.totPagF), yb)
  linhaValor(gc, w, "Retorno empresa", numTela(r.totRetE), yb + 13)
  if r.okF then
    linhaValor(gc, w, "TIR fonte", taxaTela(r.tirF), yb + 26)
  else
    linhaValor(gc, w, "TIR fonte", "nao encontrada", yb + 26, COR.aviso)
  end
  if r.okE then
    linhaValor(gc, w, "TIR empresa", taxaTela(r.tirE), yb + 39)
  else
    linhaValor(gc, w, "TIR empresa", "nao encontrada", yb + 39, COR.aviso)
  end
  if r.saldo > 1e-9 then
    linhaValor(gc, w, "Saldo nao pago", duas(r.saldo), yb + 52, COR.aviso)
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
  local tipo = telas[tela].tipo
  if tipo == "entradas" then
    local campos = camposEntradas()
    if campos[campo] == nil or not campos[campo].ativo then
      campo = primeiroAtivo(campos)
    end
    desenharCampos(gc, w, campos)
    fonte(gc, "r", 7)
    cor(gc, COR.texto)
    texto(gc, cortar(gc, campos[campo].ajuda, w - 12, false), 6, 172)
  elseif tipo == "resultado" then
    desenharResultado(gc, w)
  else
    desenharLimite(gc, w)
  end

  fonte(gc, "r", 7)
  cor(gc, COR.ajuda)
  texto(gc, "Tab/setas: campo   <- ->: tela   Enter: calcular", 6, 184)

  if msg ~= nil then
    desenharMensagem(gc, w, h)
  end
end
