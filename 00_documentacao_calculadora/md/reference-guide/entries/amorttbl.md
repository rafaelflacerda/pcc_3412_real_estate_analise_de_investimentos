---
id: "reference-guide/entries/amorttbl"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > amortTbl()"
paginas: [12, 13]
palavras_chave: ["amortTbl()", "bal()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/abs.md"
proximo: "reference-guide/entries/and.md"
---

<!-- p. 12 -->

# amortTbl()

amortTbl(NPmt,N,I,PV, [Pmt], [FV], [PpY], [CpY], [PmtAt], [roundValue]) ⇒ matrix

Amortization function that returns a matrix as an amortization table for a set of TVM arguments.

NPmt is the number of payments to be included in the table. The table starts with the first payment.

N, I, PV, Pmt, FV, PpY, CpY, and PmtAt are described in the table of TVM arguments, page 196.

- If you omit Pmt, it defaults to Pmt=tvmPmt (N,I,PV,FV,PpY,CpY,PmtAt).

- If you omit FV, it defaults to FV=0.

- The defaults for PpY, CpY, and PmtAt are the same as for the TVM functions.

<!-- p. 13 -->

roundValue specifies the number of decimal places for rounding. Default=2.

The columns in the result matrix are in this order: Payment number, amount paid to interest, amount paid to principal, and balance.

The balance displayed in row n is the balance after payment n.

You can use the output matrix as input for the other amortization functions ΣInt () and ΣPrn(), page 226, and bal(), page 17.

<!-- p. 12 -->

Catalog > [Catalog]

![p0012_i02.png](../../assets/reference-guide/p0012_i02.png)

*(exemplo não transcrito)*

<!-- p. 13 -->

Catalog > [Catalog]
