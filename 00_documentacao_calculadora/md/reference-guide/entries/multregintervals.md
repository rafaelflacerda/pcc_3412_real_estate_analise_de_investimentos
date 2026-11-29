---
id: "reference-guide/entries/multregintervals"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > MultRegIntervals"
paginas: [121, 122]
palavras_chave: ["MultRegIntervals", "stat.results", "stat.RegEqn", "stat.dfError", "stat.CLower", "stat.CUpper", "stat.ME", "stat.SE", "stat.LowerPred", "stat.UpperrPred", "stat.MEPred", "stat.SEPred"]
categoria: "Catalog >"
anterior: "reference-guide/entries/multreg.md"
proximo: "reference-guide/entries/multregtests.md"
---

<!-- p. 121 -->

# MultRegIntervals

MultRegIntervals Y, X1[, X2[, X3,…[, X10]]], XValList[, CLevel]

Computes a predicted y-value, a level C prediction interval for a single observation, and a level C confidence interval for the mean response.

A summary of results is stored in the stat.results variable. (See page 178.)

All the lists must have equal dimension.

For information on the effect of empty elements in a list, see "Empty (Void) Elements," page 253.

<!-- p. 122 -->

| Output variable | Description |
|---|---|
| stat.RegEqn | Regression Equation: b0+b1·x1+b2·x2+ ... |
| stat.ŷ | A point estimate: ŷ = b0 + b1 · xl + ... for XValList |
| stat.dfError | Error degrees of freedom |
| stat.CLower, stat.CUpper | Confidence interval for a mean response |
| stat.ME | Confidence interval margin of error |
| stat.SE | Standard error of mean response |
| stat.LowerPred, stat.UpperrPred | Prediction interval for a single observation |
| stat.MEPred | Prediction interval margin of error |
| stat.SEPred | Standard error for prediction |
| stat.bList | List of regression coefficients, {b0,b1,b2,...} |
| stat.Resid | Residuals from the regression |

<!-- p. 121 -->

Catalog > [Catalog]
