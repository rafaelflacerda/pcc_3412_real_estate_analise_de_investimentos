---
id: "reference-guide/entries/setmode"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > setMode()"
paginas: [167, 168]
palavras_chave: ["setMode()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/series.md"
proximo: "reference-guide/entries/shift.md"
---

<!-- p. 167 -->

# setMode()

setMode(modeNameInteger, settingInteger) ⇒ integer  
setMode(list) ⇒ integer list

Valid only within a function or program.

setMode(modeNameInteger, settingInteger) temporarily sets mode modeNameInteger to the new setting settingInteger, and returns an integer corresponding to the original setting of that mode. The change is limited to the duration of the program/function's execution.

modeNameInteger specifies which mode you want to set. It must be one of the mode integers from the table below.

settingInteger specifies the new setting for the mode. It must be one of the setting integers listed below for the specific mode you are setting.

<!-- p. 168 -->

setMode(list) lets you change multiple settings. list contains pairs of mode integers and setting integers. setMode (list) returns a similar list whose integer pairs represent the original modes and settings.

If you have saved all mode settings with getMode(0)→var, you can use setMode (var) to restore those settings until the function or program exits. See getMode (), page 85.

Note: The current mode settings are passed to called subroutines. If any subroutine changes a mode setting, the mode change will be lost when control returns to the calling routine.

Note for entering the example: For instructions on entering multi-line program and function definitions, refer to the Calculator section of your product guidebook.

| Mode Name | Mode Integer | Setting Integers |
|---|---|---|
| Display Digits | 1 | 1=Float, 2=Float1, 3=Float2, 4=Float3, 5=Float4, 6=Float5, 7=Float6, 8=Float7, 9=Float8, 10=Float9, 11=Float10, 12=Float11, 13=Float12, 14=Fix0, 15=Fix1, 16=Fix2, 17=Fix3, 18=Fix4, 19=Fix5, 20=Fix6, 21=Fix7, 22=Fix8, 23=Fix9, 24=Fix10, 25=Fix11, 26=Fix12 |
| Angle | 2 | 1=Radian, 2=Degree, 3=Gradian |
| Exponential Format | 3 | 1=Normal, 2=Scientific, 3=Engineering |
| Real or Complex | 4 | 1=Real, 2=Rectangular, 3=Polar |
| Auto or Approx. | 5 | 1=Auto, 2=Approximate, 3=Exact |
| Vector Format | 6 | 1=Rectangular, 2=Cylindrical, 3=Spherical |
| Base | 7 | 1=Decimal, 2=Hex, 3=Binary |
| Unit system | 8 | 1=SI, 2=Eng/US |

<!-- p. 167 -->

Catalog > [Catalog]

Display approximate value of π using the default setting for Display Digits, and then display π with a setting of Fix2. Check to see that the default is restored after the program executes.

![p0167_i01.png](../../assets/reference-guide/p0167_i01.png)

*(exemplo não transcrito)*

<!-- p. 168 -->

Catalog > [Catalog]
