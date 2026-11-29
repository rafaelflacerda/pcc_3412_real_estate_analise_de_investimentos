---
id: "reference-guide/entries/linregttest"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > LinRegtTest"
paginas: [106, 107]
palavras_chave: ["LinRegtTest", "stat.results", "stat.RegEqn", "stat.t", "stat.PVal", "stat.df", "stat.a", "stat.b", "stat.s", "stat.SESlope", "stat.r2", "stat.r"]
categoria: "Catalog >"
anterior: "reference-guide/entries/linregtintervals.md"
proximo: "reference-guide/entries/linsolve.md"
---

<!-- p. 106 -->

# LinRegtTest

LinRegtTest X,Y[,Freq[,Hypoth]]

Computes a linear regression on the X and Y lists and a t test on the value of slope β and the correlation coefficient ρ for the equation y=α+βx. It tests the null hypothesis H0:β=0 (equivalently, ρ=0) against one of three alternative hypotheses.

All the lists must have equal dimension.

X and Y are lists of independent and dependent variables.

Freq is an optional list of frequency values. Each element in Freq specifies the frequency of occurrence for each corresponding X and Y data point. The default value is 1. All elements must be integers ≥ 0.

Hypoth is an optional value specifying one of three alternative hypotheses against which the null hypothesis (H0:β=ρ=0) will be tested.

For Ha: β≠0 and ρ≠0 (default), set Hypoth=0

For Ha: β<0 and ρ<0, set Hypoth<0

For Ha: β>0 and ρ>0, set Hypoth>0

A summary of results is stored in the stat.results variable. (See page 178.)

For information on the effect of empty elements in a list, see "Empty (Void) Elements," page 253.

| Output variable | Description |
|---|---|
| stat.RegEqn | Regression equation: a + b·x |
| stat.t | t-Statistic for significance test |
| stat.PVal | Smallest level of significance at which the null hypothesis can be rejected |
| stat.df | Degrees of freedom |
| stat.a, stat.b | Regression coefficients |

<!-- p. 107 -->

| Output variable | Description |
|---|---|
| stat.s | Standard error about the line |
| stat.SESlope | Standard error of slope |
| stat.r2 | Coefficient of determination |
| stat.r | Correlation coefficient |
| stat.Resid | Residuals from the regression |

<!-- p. 106 -->

Catalog > [Catalog]
