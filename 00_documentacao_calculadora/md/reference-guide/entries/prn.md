---
id: "reference-guide/entries/prn"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Symbols > ΣPrn()"
paginas: [231, 232]
palavras_chave: ["ΣPrn()", "amortTbl()", "Bal()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/int-2.md"
proximo: "reference-guide/entries/indirection-2.md"
---

<!-- p. 231 -->

# ΣPrn()

ΣPrn(NPmt1, NPmt2, N, I, PV, [Pmt], [FV], [PpY], [CpY], [PmtAt], [roundValue]) ⇒ value

ΣPrn(NPmt1, NPmt2, amortTable) ⇒ value

Amortization function that calculates the sum of the principal during a specified range of payments.

NPmt1 and NPmt2 define the start and end boundaries of the payment range.

N, I, PV, Pmt, FV, PpY, CpY, and PmtAt are described in the table of TVM arguments, page 196.

- If you omit Pmt, it defaults to Pmt=tvmPmt (N,I,PV,FV,PpY,CpY,PmtAt).

- If you omit FV, it defaults to FV=0.

- The defaults for PpY, CpY, and PmtAt are the same as for the TVM functions.

roundValue specifies the number of decimal places for rounding. Default=2.

<!-- p. 232 -->

ΣPrn(NPmt1,NPmt2,amortTable) calculates the sum of the principal paid based on amortization table amortTable. The amortTable argument must be a matrix in the form described under amortTbl(), page 8.

Note: See also ΣInt(), above, and Bal(), page 17.

<!-- p. 231 -->

Catalog > [Catalog]

![p0231_i02.png](../../assets/reference-guide/p0231_i02.png)

*(exemplo não transcrito)*

![p0231_i03.png](../../assets/reference-guide/p0231_i03.png)

*(exemplo não transcrito)*

<!-- p. 232 -->

Catalog > [Catalog]
