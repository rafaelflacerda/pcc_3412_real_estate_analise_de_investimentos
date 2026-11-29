---
id: "reference-guide/entries/multreg"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > MultReg"
paginas: [121]
palavras_chave: ["MultReg", "stat.results", "stat.RegEqn", "stat.b0", "stat.b1", "stat.R2", "stat.Resid"]
categoria: "Catalog >"
anterior: "reference-guide/entries/mrowadd.md"
proximo: "reference-guide/entries/multregintervals.md"
---

<!-- p. 121 -->

# MultReg

MultReg Y, X1[,X2[,X3,…[,X10]]]

Calculates multiple linear regression of list Y on lists X1, X2, …, X10. A summary of results is stored in the stat.results variable. (See page 178.)

All the lists must have equal dimension.

For information on the effect of empty elements in a list, see "Empty (Void) Elements," page 253.

| Output variable | Description |
|---|---|
| stat.RegEqn | Regression Equation: b0+b1·x1+b2·x2+ ... |
| stat.b0, stat.b1, ... | Regression coefficients |
| stat.R2 | Coefficient of multiple determination |
| stat.ŷList | ŷList = b0+b1·x1+ ... |
| stat.Resid | Residuals from the regression |

Catalog > [Catalog]
