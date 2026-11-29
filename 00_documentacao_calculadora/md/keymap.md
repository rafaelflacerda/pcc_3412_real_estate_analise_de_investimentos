# Keymap: glifos das fontes de tecla e de símbolo

Os manuais desenham teclas, ícones e alguns símbolos matemáticos com fontes especiais que usam caracteres comuns
(por exemplo, `/` na fonte `TINspireKeysCX` é a tecla **ctrl**). Na conversão, cada glifo foi trocado pela
substituição desta tabela. Cada linha foi identificada olhando o recorte da primeira ocorrência (coluna Imagem),
e os pares que aparecem em mais de um manual foram conferidos em todos eles: o desenho é o mesmo.

- **tecla**: vira um token entre colchetes, como `[ctrl]` ou `[menu]`. Leia `[ctrl] [menu]` como "pressione ctrl e depois menu".
- **ícone**: vira `[ícone: …]` (ponteiros e cursores mostrados na tela).
- **símbolo**: vira o caractere Unicode (setas, letras gregas, x̄, números de chamada ❶ ❷…).

Gerado por `tools/convert/keymap_md.py` a partir de `tools/convert/keymap_dados.json`.

## Tokens de tecla mais comuns

| Token | Tecla |
|---|---|
| `[ctrl]` | ctrl |
| `[menu]` | menu |
| `[doc]` | doc ▾ |
| `[enter]` | enter |
| `[home/on]` | casa / on |
| `[esc]` | esc |
| `[tab]` | tab |
| `[shift]` | ⇧ shift |
| `[del]` | del ← |
| `[var]` | var |
| `[catalog]` | tecla do livro (catálogo) |
| `[templates]` | tecla de modelos (▫ { ▫) |
| `[scratchpad]` | tecla da calculadora (Scratchpad) |
| `[click]` | clique do touchpad |
| `[flag]` | tecla da bandeira |
| `[log]`, `[sto→]`, `[:=]`, `[≈]`… | função secundária impressa acima da tecla (desenho com cantoneiras); acessada com [ctrl] |

## Tabela completa

| Fonte | Caractere | Código | Tipo | Substituição | Exemplo (manual, página) | Contexto no PDF | Imagem |
|---|---|---|---|---|---|---|---|
| ATHENA01 | `Ç` | U+00C7 | simbolo | `p̂` | Student Software Guidebook, p. 304 | H0: p1=p2 (using the pooled sample proportion Ç) against one of the al | ![](assets/keymap/ATHENA01_U+00C7.png) |
| ICOM2Symbols | `E` | U+0045 | simbolo | `ᴇ` | Reference Guide, p. 266 | 6.6743E-11 _m3/_kg/_s2 | ![](assets/keymap/ICOM2Symbols_U+0045.png) |
| ICOM2Symbols | `F` | U+0046 | simbolo | `F` | Student Software Guidebook, p. 296 | χ² Pdf, and F Pdf), the option is available only if you type the distr | ![](assets/keymap/ICOM2Symbols_U+0046.png) |
| ICOMSymbols | `&` | U+0026 | simbolo | `→` | Student Software Guidebook, p. 114 | alternatives to using & (store), you can use “:=” or the Define comman | ![](assets/keymap/ICOMSymbols_U+0026.png) |
| ICOMSymbols | `-` | U+002D | simbolo | `−` | Student Software Guidebook, p. 302 | in two populations (p1-p2). It takes as input the count of successes i | ![](assets/keymap/ICOMSymbols_U+002D.png) |
| ICOMSymbols | `5` | U+0035 | simbolo | `▲` | Reference Guide, p. 26 | press 5 and then use 7 and 8 to move the | ![](assets/keymap/ICOMSymbols_U+0035.png) |
| ICOMSymbols | `6` | U+0036 | simbolo | `▼` | Handheld Guidebook, p. 10 | Press 6 to scroll through the languages, and then press x or · to sele | ![](assets/keymap/ICOMSymbols_U+0036.png) |
| ICOMSymbols | `7` | U+0037 | simbolo | `◀` | Reference Guide, p. 26 | press 5 and then use 7 and 8 to move the | ![](assets/keymap/ICOMSymbols_U+0037.png) |
| ICOMSymbols | `8` | U+0038 | simbolo | `▶` | Reference Guide, p. 26 | press 5 and then use 7 and 8 to move the | ![](assets/keymap/ICOMSymbols_U+0038.png) |
| ICOMSymbols | `9` | U+0039 | simbolo | `▲` | Student Software Guidebook, p. 117 | Use 9 and : to scroll the list. | ![](assets/keymap/ICOMSymbols_U+0039.png) |
| ICOMSymbols | `:` | U+003A | simbolo | `▼` | Student Software Guidebook, p. 117 | Use 9 and : to scroll the list. | ![](assets/keymap/ICOMSymbols_U+003A.png) |
| ICOMSymbols | `G` | U+0047 | simbolo | `Σ` | Student Software Guidebook, p. 292 | Sum of the data, Gx | ![](assets/keymap/ICOMSymbols_U+0047.png) |
| ICOMSymbols | `H` | U+0048 | simbolo | `ε` | Reference Guide, p. 266 | _H0 | ![](assets/keymap/ICOMSymbols_U+0048.png) |
| ICOMSymbols | `N` | U+004E | simbolo | `−` | Student Software Guidebook, p. 113 | 2.54   1.25E6   2p      xmin/10       2+3i (xN2) | ![](assets/keymap/ICOMSymbols_U+004E.png) |
| ICOMSymbols | `a` | U+0061 | simbolo | `α` | Student Software Guidebook, p. 305 | the correlation coefficient r for the equation y=a+bx. It tests the nu | ![](assets/keymap/ICOMSymbols_U+0061.png) |
| ICOMSymbols | `b` | U+0062 | simbolo | `β` | Student Software Guidebook, p. 305 | Computes a linear regression on the given data and a t test on the val | ![](assets/keymap/ICOMSymbols_U+0062.png) |
| ICOMSymbols | `c` | U+0063 | simbolo | `χ` | Student Software Guidebook, p. 298 | c2 Pdf (c2 Pdf()) | ![](assets/keymap/ICOMSymbols_U+0063.png) |
| ICOMSymbols | `f` | U+0066 | simbolo | `φ` | Reference Guide, p. 266 | _f0 | ![](assets/keymap/ICOMSymbols_U+0066.png) |
| ICOMSymbols | `m` | U+006D | simbolo | `μ` | Reference Guide, p. 266 | _m0 | ![](assets/keymap/ICOMSymbols_U+006D.png) |
| ICOMSymbols | `p` | U+0070 | simbolo | `π` | Handheld Guidebook, p. 7 | stacked fractions, p, e, radicals ‡, and other constants such as ln(5) | ![](assets/keymap/ICOMSymbols_U+0070.png) |
| ICOMSymbols | `q` | U+0071 | simbolo | `θ` | Handheld Guidebook, p. 17 | (p, à, q, and so on) | ![](assets/keymap/ICOMSymbols_U+0071.png) |
| ICOMSymbols | `r` | U+0072 | simbolo | `ρ` | Student Software Guidebook, p. 305 | the correlation coefficient r for the equation y=a+bx. It tests the nu | ![](assets/keymap/ICOMSymbols_U+0072.png) |
| ICOMSymbols | `s` | U+0073 | simbolo | `σ` | Reference Guide, p. 266 | _s | ![](assets/keymap/ICOMSymbols_U+0073.png) |
| ICOMSymbols | `v` | U+0076 | simbolo | `x̄` | Reference Guide, p. 133 | stat.v | ![](assets/keymap/ICOMSymbols_U+0076.png) |
| ICOMSymbols | `w` | U+0077 | simbolo | `ȳ` | Reference Guide, p. 182 | stat.w | ![](assets/keymap/ICOMSymbols_U+0077.png) |
| ICOMSymbols | `x` | U+0078 | simbolo | `x̄` | Reference Guide, p. 210 | stat.x | ![](assets/keymap/ICOMSymbols_U+0078.png) |
| ICOMSymbols | `y` | U+0079 | simbolo | `ȳ` | Student Software Guidebook, p. 293 | Sample mean, x or y | ![](assets/keymap/ICOMSymbols_U+0079.png) |
| ICOMSymbols | `{` | U+007B | simbolo | `≤` | Student Software Guidebook, p. 299 | integer or a list of integers. 0{p{1 must be true. numtrials must be a | ![](assets/keymap/ICOMSymbols_U+007B.png) |
| ICOMSymbols | `\|` | U+007C | simbolo | `≥` | Student Software Guidebook, p. 151 | a floating-point value \|1×10-14. To restore the default, select the do | ![](assets/keymap/ICOMSymbols_U+007C.png) |
| ICOMSymbols | `¡` | U+00A1 | simbolo | `°` | Reference Guide, p. 266 | 1.380649E-23 _J/_¡K | ![](assets/keymap/ICOMSymbols_U+00A1.png) |
| ICOMSymbols | `¦` | U+00A6 | simbolo | `•` | Program Editor Guidebook, p. 21 | You can use a function (but not a program) within an expression. For e | ![](assets/keymap/ICOMSymbols_U+00A6.png) |
| ICOMSymbols | `à` | U+00E0 | simbolo | `∕` | Handheld Guidebook, p. 17 | (p, à, q, and so on) | ![](assets/keymap/ICOMSymbols_U+00E0.png) |
| ICOMSymbols | `Ÿ` | U+0178 | simbolo | `✓` | Handheld Guidebook, p. 7 | Ÿ | ![](assets/keymap/ICOMSymbols_U+0178.png) |
| ICOMSymbols | `ƒ` | U+0192 | simbolo | `≠` | Student Software Guidebook, p. 295 | Logistic Regression (dƒ0) (LogisticD) | ![](assets/keymap/ICOMSymbols_U+0192.png) |
| ICOMSymbols | `ˆ` | U+02C6 | simbolo | `∞` | Student Software Guidebook, p. 349 | The pointer becomes a dotted vertical line and the boundary +/- ˆ disp | ![](assets/keymap/ICOMSymbols_U+02C6.png) |
| ICOMSymbols | `“` | U+201C | simbolo | `⌘` | Reference Guide, p. 164 | Macintosh®: Press “+Enter. | ![](assets/keymap/ICOMSymbols_U+201C.png) |
| ICOMSymbols | `‡` | U+2021 | simbolo | `√` | Handheld Guidebook, p. 7 | stacked fractions, p, e, radicals ‡, and other constants such as ln(5) | ![](assets/keymap/ICOMSymbols_U+2021.png) |
| Symbol | `Π` | U+03A0 | simbolo | `Π` | Student Software Guidebook, p. 120 | can be U.S. or Greek letters (but not Π or p), accented letters, and i | ![](assets/keymap/Symbol_U+03A0.png) |
| TI84KeySymbols | `Ç` | U+00C7 | simbolo | `p̂` | Reference Guide, p. 182 | Stat.Ç | ![](assets/keymap/TI84KeySymbols_U+00C7.png) |
| TINspireKeys | `;` | U+003B | tecla | `[flag]` | Handheld Guidebook, p. 54 | Use the ; key to enter specially accented or punctuated characters in  | ![](assets/keymap/TINspireKeys_U+003B.png) |
| TINspireKeys | `¢` | U+00A2 | simbolo | `▶` | Student Software Guidebook, p. 26 | Tools available for the Calculator application. Click ¢ to open the su | ![](assets/keymap/TINspireKeys_U+00A2.png) |
| TINspireKeys | `£` | U+00A3 | simbolo | `▲` | Student Software Guidebook, p. 49 | ▶When the formatting toolbar is visible, click £ (located under the to | ![](assets/keymap/TINspireKeys_U+00A3.png) |
| TINspireKeys | `¤` | U+00A4 | simbolo | `▼` | Student Software Guidebook, p. 31 | located. Click ¤ to navigate to another folder on the computer. | ![](assets/keymap/TINspireKeys_U+00A4.png) |
| TINspireKeysCX | `(` | U+0028 | tecla | `[(]` | Handheld Guidebook, p. 17 | / ( | ![](assets/keymap/TINspireKeysCX_U+0028.png) |
| TINspireKeysCX | `)` | U+0029 | tecla | `[)]` | Handheld Guidebook, p. 17 | / ) | ![](assets/keymap/TINspireKeysCX_U+0029.png) |
| TINspireKeysCX | `+` | U+002B | tecla | `[+]` | Reference Guide, p. 215 | + key | ![](assets/keymap/TINspireKeysCX_U+002B.png) |
| TINspireKeysCX | `-` | U+002D | tecla | `[-]` | Reference Guide, p. 215 | - key | ![](assets/keymap/TINspireKeysCX_U+002D.png) |
| TINspireKeysCX | `.` | U+002E | tecla | `[del]` | Handheld Guidebook, p. 8 | . Deletes the previous | ![](assets/keymap/TINspireKeysCX_U+002E.png) |
| TINspireKeysCX | `/` | U+002F | tecla | `[ctrl]` | Reference Guide, p. 5 | /p keys | ![](assets/keymap/TINspireKeysCX_U+002F.png) |
| TINspireKeysCX | `0` | U+0030 | tecla | `[0]` | Reference Guide, p. 240 | 0B keys, 0H keys | ![](assets/keymap/TINspireKeysCX_U+0030.png) |
| TINspireKeysCX | `1` | U+0031 | tecla | `[1]` | Reference Guide, p. 232 | 1 key | ![](assets/keymap/TINspireKeysCX_U+0031.png) |
| TINspireKeysCX | `2` | U+0032 | tecla | `[2]` | Handheld Guidebook, p. 20 | / 2 | ![](assets/keymap/TINspireKeysCX_U+0032.png) |
| TINspireKeysCX | `3` | U+0033 | tecla | `[3]` | Handheld Guidebook, p. 9 | default setting, press c 5 3 to access the Handheld Setup screen where | ![](assets/keymap/TINspireKeysCX_U+0033.png) |
| TINspireKeysCX | `4` | U+0034 | tecla | `[4]` | Handheld Guidebook, p. 20 | / 4 / / 6 | ![](assets/keymap/TINspireKeysCX_U+0034.png) |
| TINspireKeysCX | `5` | U+0035 | tecla | `[5]` | Handheld Guidebook, p. 9 | default setting, press c 5 3 to access the Handheld Setup screen where | ![](assets/keymap/TINspireKeysCX_U+0035.png) |
| TINspireKeysCX | `6` | U+0036 | tecla | `[6]` | Handheld Guidebook, p. 20 | / 4 / / 6 | ![](assets/keymap/TINspireKeysCX_U+0036.png) |
| TINspireKeysCX | `7` | U+0037 | tecla | `[7]` | Handheld Guidebook, p. 15 | To go back to the beginning of the file, press / 7. | ![](assets/keymap/TINspireKeysCX_U+0037.png) |
| TINspireKeysCX | `8` | U+0038 | tecla | `[8]` | Handheld Guidebook, p. 19 | / 8 | ![](assets/keymap/TINspireKeysCX_U+0038.png) |
| TINspireKeysCX | `9` | U+0039 | tecla | `[9]` | Handheld Guidebook, p. 15 | To page up, press / 9. | ![](assets/keymap/TINspireKeysCX_U+0039.png) |
| TINspireKeysCX | `;` | U+003B | tecla | `[flag]` | Handheld Guidebook, p. 16 | ; | ![](assets/keymap/TINspireKeysCX_U+003B.png) |
| TINspireKeysCX | `=` | U+003D | tecla | `[=]` | Reference Guide, p. 123 | /= keys | ![](assets/keymap/TINspireKeysCX_U+003D.png) |
| TINspireKeysCX | `@` | U+0040 | tecla | `[return]` | Reference Guide, p. 192 | by pressing @ instead of ·. | ![](assets/keymap/TINspireKeysCX_U+0040.png) |
| TINspireKeysCX | `A` | U+0041 | tecla | `[A]` | Handheld Guidebook, p. 13 | the Home screen, type A. | ![](assets/keymap/TINspireKeysCX_U+0041.png) |
| TINspireKeysCX | `B` | U+0042 | tecla | `[B]` | Reference Guide, p. 240 | 0B keys, 0H keys | ![](assets/keymap/TINspireKeysCX_U+0042.png) |
| TINspireKeysCX | `C` | U+0043 | tecla | `[C]` | Handheld Guidebook, p. 16 | / C | ![](assets/keymap/TINspireKeysCX_U+0043.png) |
| TINspireKeysCX | `E` | U+0045 | tecla | `[E]` | Reference Guide, p. 63 | different from pressing the character E | ![](assets/keymap/TINspireKeysCX_U+0045.png) |
| TINspireKeysCX | `F` | U+0046 | tecla | `[F]` | Handheld Guidebook, p. 19 | / F | ![](assets/keymap/TINspireKeysCX_U+0046.png) |
| TINspireKeysCX | `G` | U+0047 | tecla | `[G]` | Handheld Guidebook, p. 19 | / G | ![](assets/keymap/TINspireKeysCX_U+0047.png) |
| TINspireKeysCX | `H` | U+0048 | tecla | `[H]` | Reference Guide, p. 240 | 0B keys, 0H keys | ![](assets/keymap/TINspireKeysCX_U+0048.png) |
| TINspireKeysCX | `I` | U+0049 | tecla | `[I]` | Handheld Guidebook, p. 17 | / I | ![](assets/keymap/TINspireKeysCX_U+0049.png) |
| TINspireKeysCX | `K` | U+004B | tecla | `[K]` | Handheld Guidebook, p. 17 | / K | ![](assets/keymap/TINspireKeysCX_U+004B.png) |
| TINspireKeysCX | `L` | U+004C | tecla | `[L]` | Handheld Guidebook, p. 23 | Click inside the list, and then press L to jump to the entries that be | ![](assets/keymap/TINspireKeysCX_U+004C.png) |
| TINspireKeysCX | `M` | U+004D | tecla | `[M]` | Handheld Guidebook, p. 20 | / M | ![](assets/keymap/TINspireKeysCX_U+004D.png) |
| TINspireKeysCX | `N` | U+004E | tecla | `[N]` | Handheld Guidebook, p. 17 | / N | ![](assets/keymap/TINspireKeysCX_U+004E.png) |
| TINspireKeysCX | `O` | U+004F | tecla | `[O]` | Handheld Guidebook, p. 17 | / O | ![](assets/keymap/TINspireKeysCX_U+004F.png) |
| TINspireKeysCX | `R` | U+0052 | tecla | `[R]` | Handheld Guidebook, p. 20 | / R | ![](assets/keymap/TINspireKeysCX_U+0052.png) |
| TINspireKeysCX | `S` | U+0053 | tecla | `[S]` | Handheld Guidebook, p. 17 | / S | ![](assets/keymap/TINspireKeysCX_U+0053.png) |
| TINspireKeysCX | `T` | U+0054 | tecla | `[T]` | Handheld Guidebook, p. 20 | / T | ![](assets/keymap/TINspireKeysCX_U+0054.png) |
| TINspireKeysCX | `V` | U+0056 | tecla | `[V]` | Handheld Guidebook, p. 16 | / V | ![](assets/keymap/TINspireKeysCX_U+0056.png) |
| TINspireKeysCX | `W` | U+0057 | tecla | `[W]` | Handheld Guidebook, p. 17 | / W | ![](assets/keymap/TINspireKeysCX_U+0057.png) |
| TINspireKeysCX | `X` | U+0058 | tecla | `[X]` | Handheld Guidebook, p. 16 | / X | ![](assets/keymap/TINspireKeysCX_U+0058.png) |
| TINspireKeysCX | `Y` | U+0059 | tecla | `[Y]` | Handheld Guidebook, p. 16 | / Y | ![](assets/keymap/TINspireKeysCX_U+0059.png) |
| TINspireKeysCX | `Z` | U+005A | tecla | `[Z]` | Handheld Guidebook, p. 16 | / Z | ![](assets/keymap/TINspireKeysCX_U+005A.png) |
| TINspireKeysCX | `^` | U+005E | tecla | `[.]` | Reference Guide, p. 219 | ^+ keys | ![](assets/keymap/TINspireKeysCX_U+005E.png) |
| TINspireKeysCX | `_` | U+005F | tecla | `[space]` | Reference Guide, p. 195 | to type _ , press /_. | ![](assets/keymap/TINspireKeysCX_U+005F.png) |
| TINspireKeysCX | `a` | U+0061 | tecla | `[click]` | Student Software Guidebook, p. 314 | Handheld: Press / a to grab, and then swipe or use the arrow keys to d | ![](assets/keymap/TINspireKeysCX_U+0061.png) |
| TINspireKeysCX | `b` | U+0062 | tecla | `[menu]` | Handheld Guidebook, p. 8 | bDisplays the application or | ![](assets/keymap/TINspireKeysCX_U+0062.png) |
| TINspireKeysCX | `c` | U+0063 | tecla | `[home/on]` | Reference Guide, p. 74 | Handheld: Hold down the c key | ![](assets/keymap/TINspireKeysCX_U+0063.png) |
| TINspireKeysCX | `d` | U+0064 | tecla | `[esc]` | Reference Guide, p. 268 | The d or c key was pressed during a long calculation or during program | ![](assets/keymap/TINspireKeysCX_U+0064.png) |
| TINspireKeysCX | `e` | U+0065 | tecla | `[tab]` | Handheld Guidebook, p. 8 | e Moves to the next entry field. | ![](assets/keymap/TINspireKeysCX_U+0065.png) |
| TINspireKeysCX | `g` | U+0067 | tecla | `[shift]` | Handheld Guidebook, p. 8 | g Makes the next character typed upper-case. | ![](assets/keymap/TINspireKeysCX_U+0067.png) |
| TINspireKeysCX | `h` | U+0068 | tecla | `[var]` | Reference Guide, p. 239 | /h key | ![](assets/keymap/TINspireKeysCX_U+0068.png) |
| TINspireKeysCX | `i` | U+0069 | tecla | `[EE]` | Reference Guide, p. 232 | i key | ![](assets/keymap/TINspireKeysCX_U+0069.png) |
| TINspireKeysCX | `k` | U+006B | tecla | `[catalog]` | Reference Guide, p. 221 | /k keys | ![](assets/keymap/TINspireKeysCX_U+006B.png) |
| TINspireKeysCX | `l` | U+006C | tecla | `[^]` | Reference Guide, p. 5 | l key | ![](assets/keymap/TINspireKeysCX_U+006C.png) |
| TINspireKeysCX | `p` | U+0070 | tecla | `[÷]` | Reference Guide, p. 5 | /p keys | ![](assets/keymap/TINspireKeysCX_U+0070.png) |
| TINspireKeysCX | `q` | U+0071 | tecla | `[x²]` | Reference Guide, p. 5 | /q keys | ![](assets/keymap/TINspireKeysCX_U+0071.png) |
| TINspireKeysCX | `r` | U+0072 | tecla | `[×]` | Reference Guide, p. 216 | r key | ![](assets/keymap/TINspireKeysCX_U+0072.png) |
| TINspireKeysCX | `s` | U+0073 | tecla | `[10ˣ]` | Reference Guide, p. 6 | /s key | ![](assets/keymap/TINspireKeysCX_U+0073.png) |
| TINspireKeysCX | `t` | U+0074 | tecla | `[templates]` | Reference Guide, p. 240 | /t keys | ![](assets/keymap/TINspireKeysCX_U+0074.png) |
| TINspireKeysCX | `u` | U+0075 | tecla | `[eˣ]` | Reference Guide, p. 6 | u keys | ![](assets/keymap/TINspireKeysCX_U+0075.png) |
| TINspireKeysCX | `v` | U+0076 | tecla | `[(-)]` | Reference Guide, p. 17 | /v keys | ![](assets/keymap/TINspireKeysCX_U+0076.png) |
| TINspireKeysCX | `x` | U+0078 | tecla | `[click]` | Handheld Guidebook, p. 10 | Press 6 to scroll through the languages, and then press x or · to sele | ![](assets/keymap/TINspireKeysCX_U+0078.png) |
| TINspireKeysCX | `y` | U+0079 | simbolo | `ŷ` | Reference Guide, p. 106 | stat.y | ![](assets/keymap/TINspireKeysCX_U+0079.png) |
| TINspireKeysCX | `}` | U+007D | icone | `[ícone: ponteiro ocupado]` | Program Editor Guidebook, p. 13 | While a program or function is running, the busy pointer } is displaye | ![](assets/keymap/TINspireKeysCX_U+007D.png) |
| TINspireKeysCX | `~` | U+007E | tecla | `[doc]` | Handheld Guidebook, p. 8 | ~ Opens the Document menu. | ![](assets/keymap/TINspireKeysCX_U+007E.png) |
| TINspireKeysCX | `¡` | U+00A1 | simbolo | `◀` | Handheld Guidebook, p. 14 | ¡ ¢ | ![](assets/keymap/TINspireKeysCX_U+00A1.png) |
| TINspireKeysCX | `¢` | U+00A2 | simbolo | `▶` | Reference Guide, p. 5 | (¢). | ![](assets/keymap/TINspireKeysCX_U+00A2.png) |
| TINspireKeysCX | `£` | U+00A3 | simbolo | `▲` | Handheld Guidebook, p. 18 | / £ | ![](assets/keymap/TINspireKeysCX_U+00A3.png) |
| TINspireKeysCX | `¤` | U+00A4 | simbolo | `▼` | Handheld Guidebook, p. 18 | / ¤ | ![](assets/keymap/TINspireKeysCX_U+00A4.png) |
| TINspireKeysCX | `µ` | U+00B5 | tecla | `[trig]` | Reference Guide, p. 34 | µ key | ![](assets/keymap/TINspireKeysCX_U+00B5.png) |
| TINspireKeysCX | `·` | U+00B7 | tecla | `[enter]` | Reference Guide, p. 17 | argument and pressing /·. | ![](assets/keymap/TINspireKeysCX_U+00B7.png) |
| TINspireKeysCX | `¹` | U+00B9 | tecla | `[π▸]` | Handheld Guidebook, p. 17 | ¹ | ![](assets/keymap/TINspireKeysCX_U+00B9.png) |
| TINspireKeysCX | `º` | U+00BA | tecla | `[?!▸]` | Reference Guide, p. 54 | Use a prime symbol (press º) to denote | ![](assets/keymap/TINspireKeysCX_U+00BA.png) |
| TINspireKeysCX | `»` | U+00BB | tecla | `[scratchpad]` | Handheld Guidebook, p. 8 | » Opens the Scratchpad for performing quick | ![](assets/keymap/TINspireKeysCX_U+00BB.png) |
| TINspireKeysCX | `À` | U+00C0 | simbolo | `❶` | Handheld Guidebook, p. 35 | À | ![](assets/keymap/TINspireKeysCX_U+00C0.png) |
| TINspireKeysCX | `Á` | U+00C1 | simbolo | `❷` | Handheld Guidebook, p. 35 | Á | ![](assets/keymap/TINspireKeysCX_U+00C1.png) |
| TINspireKeysCX | `Â` | U+00C2 | simbolo | `❸` | Handheld Guidebook, p. 49 | Â Collapsed folder | ![](assets/keymap/TINspireKeysCX_U+00C2.png) |
| TINspireKeysCX | `Ã` | U+00C3 | simbolo | `❹` | Handheld Guidebook, p. 49 | Ã System status indicators | ![](assets/keymap/TINspireKeysCX_U+00C3.png) |
| TINspireKeysCX | `Ä` | U+00C4 | simbolo | `❺` | Handheld Guidebook, p. 49 | Ä File size | ![](assets/keymap/TINspireKeysCX_U+00C4.png) |
| TINspireKeysCX | `Å` | U+00C5 | simbolo | `❻` | Student Software Guidebook, p. 15 | Å | ![](assets/keymap/TINspireKeysCX_U+00C5.png) |
| TINspireKeysCX | `Æ` | U+00C6 | simbolo | `❼` | Student Software Guidebook, p. 32 | Æ | ![](assets/keymap/TINspireKeysCX_U+00C6.png) |
| TINspireKeysCX | `Ê` | U+00CA | tecla | `[CAPS]` | Handheld Guidebook, p. 15 | Shows status of the g, /, and Ê keys. | ![](assets/keymap/TINspireKeysCX_U+00CA.png) |
| TINspireKeysCX | `Ë` | U+00CB | tecla | `[sto→]` | Python Guidebook, p. 51 | Ë | ![](assets/keymap/TINspireKeysCX_U+00CB.png) |
| TINspireKeysCX | `Ì` | U+00CC | tecla | `[clear]` | Python Guidebook, p. 51 | Ì | ![](assets/keymap/TINspireKeysCX_U+00CC.png) |
| TINspireKeysCX | `Í` | U+00CD | tecla | `[\|≠≥▸]` | Python Guidebook, p. 51 | Í | ![](assets/keymap/TINspireKeysCX_U+00CD.png) |
| TINspireKeysCX | `Î` | U+00CE | tecla | `[?]` | Python Guidebook, p. 51 | Î | ![](assets/keymap/TINspireKeysCX_U+00CE.png) |
| TINspireKeysCX | `Ï` | U+00CF | tecla | `[:=]` | Python Guidebook, p. 51 | Ï | ![](assets/keymap/TINspireKeysCX_U+00CF.png) |
| TINspireKeysCX | `Ñ` | U+00D1 | tecla | `[ⁿ√x]` | Python Guidebook, p. 51 | Ñ | ![](assets/keymap/TINspireKeysCX_U+00D1.png) |
| TINspireKeysCX | `Ò` | U+00D2 | tecla | `[√]` | Python Guidebook, p. 52 | Ò | ![](assets/keymap/TINspireKeysCX_U+00D2.png) |
| TINspireKeysCX | `Ó` | U+00D3 | tecla | `["□"]` | Python Guidebook, p. 52 | Ó | ![](assets/keymap/TINspireKeysCX_U+00D3.png) |
| TINspireKeysCX | `Ô` | U+00D4 | tecla | `[□/□]` | Python Guidebook, p. 52 | Ô | ![](assets/keymap/TINspireKeysCX_U+00D4.png) |
| TINspireKeysCX | `Õ` | U+00D5 | tecla | `[ln]` | Python Guidebook, p. 52 | Õ | ![](assets/keymap/TINspireKeysCX_U+00D5.png) |
| TINspireKeysCX | `Ö` | U+00D6 | tecla | `[log]` | Student Software Guidebook, p. 463 | When a students presses Ö on the software, only calculations in log10  | ![](assets/keymap/TINspireKeysCX_U+00D6.png) |
| TINspireKeysCX | `Ú` | U+00DA | tecla | `[{ }]` | Python Guidebook, p. 52 | Ú | ![](assets/keymap/TINspireKeysCX_U+00DA.png) |
| TINspireKeysCX | `Û` | U+00DB | tecla | `[[ ]]` | Python Guidebook, p. 52 | Û | ![](assets/keymap/TINspireKeysCX_U+00DB.png) |
| TINspireKeysCX | `Þ` | U+00DE | tecla | `[≈]` | Python Guidebook, p. 52 | Þ | ![](assets/keymap/TINspireKeysCX_U+00DE.png) |
| TINspireKeysCX | `é` | U+00E9 | icone | `[ícone: cursor de troca de aplicativo]` | Handheld Guidebook, p. 40 | Swap App cursor é is displayed on the screen. | ![](assets/keymap/TINspireKeysCX_U+00E9.png) |
| TINspireKeysCX | `ó` | U+00F3 | icone | `[ícone: ajuste vertical]` | Student Software Guidebook, p. 338 | changes to ó on the vertical axis or ô on the horizontal axis. | ![](assets/keymap/TINspireKeysCX_U+00F3.png) |
| TINspireKeysCX | `ô` | U+00F4 | icone | `[ícone: dilatação]` | Student Software Guidebook, p. 338 | changes to indicate whether Translation (ö) or Dilation (ô) is availab | ![](assets/keymap/TINspireKeysCX_U+00F4.png) |
| TINspireKeysCX | `ö` | U+00F6 | icone | `[ícone: translação]` | Student Software Guidebook, p. 338 | changes to indicate whether Translation (ö) or Dilation (ô) is availab | ![](assets/keymap/TINspireKeysCX_U+00F6.png) |
| TINspireKeysCX | `÷` | U+00F7 | icone | `[ícone: mão aberta]` | Handheld Guidebook, p. 44 | Either press and hold x or press / x until the grab cursor ÷ is displa | ![](assets/keymap/TINspireKeysCX_U+00F7.png) |
| TINspireKeysCX | `ù` | U+00F9 | icone | `[ícone: mão fechada]` | Student Software Guidebook, p. 338 | Click to grab. The pointer changes to a grasping hand ù. Drag to the d | ![](assets/keymap/TINspireKeysCX_U+00F9.png) |
| TINspireKeysTouch | `b` | U+0062 | tecla | `[menu]` | Handheld Guidebook, p. 93 | On a TI-Nspire™handheld, press b. | ![](assets/keymap/TINspireKeysTouch_U+0062.png) |

## Observações

- `TINspireKeysCX` `¡ ¢ £ ¤` desenham triângulos cheios. Conforme o contexto, são as setas do touchpad ("[ctrl] ▲" = page up) ou o símbolo ▸ impresso em teclas de múltiplas opções ("A ▶ symbol on a key indicates access to multiple options"). Por isso viram os próprios triângulos ◀ ▶ ▲ ▼, e não um token de tecla.
- `ICOMSymbols` `à` (U+00E0) aparece só em "(π, ∕, θ, and so on)". O desenho é uma barra inclinada fina e foi transcrito como `∕` (U+2215). A transcrição segue o desenho; o símbolo pretendido não foi confirmado (recortes em `docs/referencia/glifo-icomsymbols-U00E0/`).
- `TINspireKeysCX` `x` e `a` são dois desenhos da tecla de clique do touchpad (mão com ponteiro, e só ponteiro). Os dois viram `[click]`.
- `TINspireKeysCX` `y` não é tecla: desenha ŷ em `stat.ŷ`.
