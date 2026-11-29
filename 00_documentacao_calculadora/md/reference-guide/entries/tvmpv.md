---
id: "reference-guide/entries/tvmpv"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > tvmPV()"
paginas: [200]
palavras_chave: ["tvmPV()", "tvm.pv", "tvm.pmt", "amortTbl()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/tvmpmt.md"
proximo: "reference-guide/entries/twovar.md"
---

<!-- p. 200 -->

# tvmPV()

tvmPV(N,I,Pmt,FV,[PpY],[CpY], [PmtAt]) ⇒ value

Financial function that calculates the present value.

Note: Arguments used in the TVM functions are described in the table of TVM arguments, page 196. See also amortTbl(), page 8.

| TVM argument* | Description | Data type |
|---|---|---|
| N | Number of payment periods | real number |
| I | Annual interest rate | real number |
| PV | Present value | real number |
| Pmt | Payment amount | real number |
| FV | Future value | real number |
| PpY | Payments per year, default=1 | integer > 0 |
| CpY | Compounding periods per year, default=1 | integer > 0 |
| PmtAt | Payment due at the end or beginning of each period, default=end | integer (0=end, 1=beginning) |

* These time-value-of-money argument names are similar to the TVM variable names (such as tvm.pv and tvm.pmt) that are used by the Calculator application's finance solver. Financial functions, however, do not store their argument values or results to the TVM variables.

Catalog > [Catalog]

![p0200_i02.png](../../assets/reference-guide/p0200_i02.png)

*(exemplo não transcrito)*
