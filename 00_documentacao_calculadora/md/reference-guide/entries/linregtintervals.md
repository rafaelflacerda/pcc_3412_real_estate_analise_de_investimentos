---
id: "reference-guide/entries/linregtintervals"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > LinRegtIntervals"
paginas: [104, 105, 106]
palavras_chave: ["LinRegtIntervals", "stat.results", "stat.RegEqn", "stat.a", "stat.b", "stat.df", "stat.r2", "stat.r", "stat.Resid", "stat.CLower", "stat.CUpper", "stat.ME"]
categoria: "Catalog >"
anterior: "reference-guide/entries/linregmx.md"
proximo: "reference-guide/entries/linregttest.md"
---

<!-- p. 104 -->

# LinRegtIntervals

LinRegtIntervals X,Y[,F[,0[,CLev]]]

For Slope. Computes a level C confidence interval for the slope.

LinRegtIntervals X,Y[,F[,1,Xval[,CLev]]]

For Response. Computes a predicted y-value, a level C prediction interval for a single observation, and a level C confidence interval for the mean response.

A summary of results is stored in the stat.results variable. (See page 178.)

<!-- p. 105 -->

All the lists must have equal dimension.

X and Y are lists of independent and dependent variables.

F is an optional list of frequency values. Each element in F specifies the frequency of occurrence for each corresponding X and Y data point. The default value is 1. All elements must be integers ≥ 0.

For information on the effect of empty elements in a list, see "Empty (Void) Elements," page 253.

| Output variable | Description |
|---|---|
| stat.RegEqn | Regression Equation: a+b·x |
| stat.a, stat.b | Regression coefficients |
| stat.df | Degrees of freedom |
| stat.r2 | Coefficient of determination |
| stat.r | Correlation coefficient |
| stat.Resid | Residuals from the regression |

For Slope type only

| Output variable | Description |
|---|---|
| [stat.CLower, stat.CUpper] | Confidence interval for the slope |
| stat.ME | Confidence interval margin of error |
| stat.SESlope | Standard error of slope |
| stat.s | Standard error about the line |

For Response type only

| Output variable | Description |
|---|---|
| [stat.CLower, stat.CUpper] | Confidence interval for the mean response |
| stat.ME | Confidence interval margin of error |
| stat.SE | Standard error of mean response |
| [stat.LowerPred, stat.UpperPred] | Prediction interval for a single observation |
| stat.MEPred | Prediction interval margin of error |

<!-- p. 106 -->

| Output variable | Description |
|---|---|
| stat.SEPred | Standard error for prediction |
| stat.ŷ | a + b·XVal |

<!-- p. 104 -->

Catalog > [Catalog]

<!-- p. 105 -->

Catalog > [Catalog]
