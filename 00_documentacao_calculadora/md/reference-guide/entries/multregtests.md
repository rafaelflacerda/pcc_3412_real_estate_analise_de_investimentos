---
id: "reference-guide/entries/multregtests"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > MultRegTests"
paginas: [122, 123]
palavras_chave: ["MultRegTests", "stat.results", "stat.RegEqn", "stat.F", "stat.PVal", "stat.R2", "stat.AdjR2", "stat.s", "stat.DW", "stat.dfReg", "stat.SSReg", "stat.MSReg"]
categoria: "Catalog >"
anterior: "reference-guide/entries/multregintervals.md"
proximo: "reference-guide/entries/nand.md"
---

<!-- p. 122 -->

# MultRegTests

MultRegTests Y, X1[, X2[, X3,…[, X10]]]

Multiple linear regression test computes a multiple linear regression on the given data and provides the global F test statistic and t test statistics for the coefficients.

A summary of results is stored in the stat.results variable. (See page 178.)

For information on the effect of empty elements in a list, see "Empty (Void) Elements," page 253.

Outputs

| Output variable | Description |
|---|---|
| stat.RegEqn | Regression Equation: b0+b1·x1+b2·x2+ ... |
| stat.F | Global F test statistic |
| stat.PVal | P-value associated with global F statistic |
| stat.R2 | Coefficient of multiple determination |
| stat.AdjR2 | Adjusted coefficient of multiple determination |

<!-- p. 123 -->

| Output variable | Description |
|---|---|
| stat.s | Standard deviation of the error |
| stat.DW | Durbin-Watson statistic; used to determine whether first-order auto correlation is present in the model |
| stat.dfReg | Regression degrees of freedom |
| stat.SSReg | Regression sum of squares |
| stat.MSReg | Regression mean square |
| stat.dfError | Error degrees of freedom |
| stat.SSError | Error sum of squares |
| stat.MSError | Error mean square |
| stat.bList | {b0,b1,...} List of coefficients |
| stat.tList | List of t statistics, one for each coefficient in the bList |
| stat.PList | List P-values for each t statistic |
| stat.SEList | List of standard errors for coefficients in bList |
| stat.ŷList | ŷList = b0+b1·x1+ . . . |
| stat.Resid | Residuals from the regression |
| stat.sResid | Standardized residuals; obtained by dividing a residual by its standard deviation |
| stat.CookDist | Cook's distance; measure of the influence of an observation based on the residual and leverage |
| stat.Leverage | Measure of how far the values of the independent variable are from their mean values |

<!-- p. 122 -->

Catalog > [Catalog]
