---
id: "reference-guide/entries/quartreg"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > QuartReg"
paginas: [146, 147]
palavras_chave: ["QuartReg", "stat.results", "stat.RegEqn", "stat.a", "stat.b", "stat.c", "stat.d", "stat.e", "stat.R2", "stat.Resid", "stat.XReg", "stat.YReg"]
categoria: "Catalog >"
anterior: "reference-guide/entries/quadreg.md"
proximo: "reference-guide/entries/rto-p.md"
---

<!-- p. 146 -->

# QuartReg

QuartReg X,Y[, Freq][, Category, Include]]

Computes the quartic polynomial regression y = a·x4+b·x3+c· x2+d·x+e on lists X and Y with frequency Freq. A summary of results is stored in the stat.results variable. (See page 178.)

All the lists must have equal dimension except for Include.

X and Y are lists of independent and dependent variables.

Freq is an optional list of frequency values. Each element in Freq specifies the frequency of occurrence for each corresponding X and Y data point. The default value is 1. All elements must be integers ≥ 0.

Category is a list of category codes for the corresponding X and Y data.

Include is a list of one or more of the category codes. Only those data items whose category code is included in this list are included in the calculation.

For information on the effect of empty elements in a list, see "Empty (Void) Elements," page 253.

| Output variable | Description |
|---|---|
| stat.RegEqn | Regression equation: a·x4+b·x3+c· x2+d·x+e |

<!-- p. 147 -->

| Output variable | Description |
|---|---|
| stat.a, stat.b, stat.c, stat.d, stat.e | Regression coefficients |
| stat.R2 | Coefficient of determination |
| stat.Resid | Residuals from the regression |
| stat.XReg | List of data points in the modified X List actually used in the regression based on restrictions of Freq, Category List, and Include Categories |
| stat.YReg | List of data points in the modified Y List actually used in the regression based on restrictions of Freq, Category List, and Include Categories |
| stat.FreqReg | List of frequencies corresponding to stat.XReg and stat.YReg |

<!-- p. 146 -->

Catalog > [Catalog]
