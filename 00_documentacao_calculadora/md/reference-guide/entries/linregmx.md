---
id: "reference-guide/entries/linregmx"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > LinRegMx"
paginas: [103, 104]
palavras_chave: ["LinRegMx", "stat.results", "stat.RegEqn", "stat.m", "stat.b", "stat.r2", "stat.r", "stat.Resid", "stat.XReg", "stat.YReg", "stat.FreqReg"]
categoria: "Catalog >"
anterior: "reference-guide/entries/linregbx.md"
proximo: "reference-guide/entries/linregtintervals.md"
---

<!-- p. 103 -->

# LinRegMx

LinRegMx X,Y[,[Freq][,Category,Include]]

Computes the linear regression y = m·x+b on lists X and Y with frequency Freq. A summary of results is stored in the stat.results variable. (See page 178.)

All the lists must have equal dimension except for Include.

X and Y are lists of independent and dependent variables.

<!-- p. 104 -->

Freq is an optional list of frequency values. Each element in Freq specifies the frequency of occurrence for each corresponding X and Y data point. The default value is 1. All elements must be integers ≥ 0.

Category is a list of category codes for the corresponding X and Y data.

Include is a list of one or more of the category codes. Only those data items whose category code is included in this list are included in the calculation.

For information on the effect of empty elements in a list, see "Empty (Void) Elements," page 253.

| Output variable | Description |
|---|---|
| stat.RegEqn | Regression Equation: y = m·x+b |
| stat.m, stat.b | Regression coefficients |
| stat.r2 | Coefficient of determination |
| stat.r | Correlation coefficient |
| stat.Resid | Residuals from the regression |
| stat.XReg | List of data points in the modified X List actually used in the regression based on restrictions of Freq, Category List, and Include Categories |
| stat.YReg | List of data points in the modified Y List actually used in the regression based on restrictions of Freq, Category List, and Include Categories |
| stat.FreqReg | List of frequencies corresponding to stat.XReg and stat.YReg |

<!-- p. 103 -->

Catalog > [Catalog]

<!-- p. 104 -->

Catalog > [Catalog]
