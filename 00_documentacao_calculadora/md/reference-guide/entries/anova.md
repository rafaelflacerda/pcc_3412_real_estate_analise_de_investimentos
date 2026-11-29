---
id: "reference-guide/entries/anova"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > ANOVA"
paginas: [14, 15]
palavras_chave: ["ANOVA", "stat.results", "stat.F", "stat.PVal", "stat.df", "stat.SS", "stat.MS", "stat.dfError", "stat.SSError", "stat.MSError", "stat.sp", "stat.xbarlist"]
categoria: "Catalog >"
anterior: "reference-guide/entries/angle.md"
proximo: "reference-guide/entries/anova2way.md"
---

<!-- p. 14 -->

# ANOVA

ANOVA List1,List2[,List3,...,List20][,Flag]

Performs a one-way analysis of variance for comparing the means of two to 20 populations. A summary of results is stored in the stat.results variable. (page 178)

Flag=0 for Data, Flag=1 for Stats

| Output variable | Description |
|---|---|
| stat.F | Value of the F statistic |
| stat.PVal | Smallest level of significance at which the null hypothesis can be rejected |

<!-- p. 15 -->

| Output variable | Description |
|---|---|
| stat.df | Degrees of freedom of the groups |
| stat.SS | Sum of squares of the groups |
| stat.MS | Mean squares for the groups |
| stat.dfError | Degrees of freedom of the errors |
| stat.SSError | Sum of squares of the errors |
| stat.MSError | Mean square for the errors |
| stat.sp | Pooled standard deviation |
| stat.xbarlist | Mean of the input of the lists |
| stat.CLowerList | 95% confidence intervals for the mean of each input list |
| stat.CUpperList | 95% confidence intervals for the mean of each input list |

<!-- p. 14 -->

Catalog > [Catalog]
