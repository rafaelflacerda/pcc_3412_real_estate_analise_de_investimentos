---
id: "reference-guide/entries/int-2"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Symbols > ΣInt()"
paginas: [230, 231]
palavras_chave: ["ΣInt()", "amortTbl()", "Bal()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/sumseq-2.md"
proximo: "reference-guide/entries/prn.md"
---

<!-- p. 230 -->

# ΣInt()

ΣInt(NPmt1, NPmt2, N, I, PV ,[Pmt], [FV], [PpY], [CpY], [PmtAt], [roundValue]) ⇒ value

ΣInt(NPmt1,NPmt2,amortTable) ⇒ value

Amortization function that calculates the sum of the interest during a specified range of payments.

NPmt1 and NPmt2 define the start and end boundaries of the payment range.

N, I, PV, Pmt, FV, PpY, CpY, and PmtAt are described in the table of TVM arguments, page 196.

<!-- p. 231 -->

- If you omit Pmt, it defaults to Pmt=tvmPmt (N,I,PV,FV,PpY,CpY,PmtAt).

- If you omit FV, it defaults to FV=0.

- The defaults for PpY, CpY, and PmtAt are the same as for the TVM functions.

roundValue specifies the number of decimal places for rounding. Default=2.

ΣInt(NPmt1,NPmt2,amortTable) calculates the sum of the interest based on amortization table amortTable. The amortTable argument must be a matrix in the form described under amortTbl(), page 8.

Note: See also ΣPrn(), below, and Bal(), page 17.

<!-- p. 230 -->

Catalog > [Catalog]

![p0230_i04.png](../../assets/reference-guide/p0230_i04.png)

*(exemplo não transcrito)*

<!-- p. 231 -->

Catalog > [Catalog]

![p0231_i01.png](../../assets/reference-guide/p0231_i01.png)

*(exemplo não transcrito)*
