---
id: "reference-guide/entries/anova2way"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > ANOVA2way"
paginas: [15, 16, 17]
palavras_chave: ["ANOVA2way", "stat.results", "stat.F", "stat.PVal", "stat.df", "stat.SS", "stat.MS", "stat.FBlock", "stat.PValBlock", "stat.dfBlock", "stat.SSBlock", "stat.MSBlock"]
categoria: "Catalog >"
anterior: "reference-guide/entries/anova.md"
proximo: "reference-guide/entries/ans.md"
---

<!-- p. 15 -->

# ANOVA2way

ANOVA2way List1,List2[,List3,…,List10][,levRow]

Computes a two-way analysis of variance for comparing the means of two to 10 populations. A summary of results is stored in the stat.results variable. (See page 178.)

LevRow=0 for Block

LevRow=2,3,...,Len-1, for Two Factor, where Len=length(List1)=length(List2) = … = length(List10) and Len / LevRow Î {2,3,…}

Outputs: Block Design

| Output variable | Description |
|---|---|
| stat.F | F statistic of the column factor |
| stat.PVal | Smallest level of significance at which the null hypothesis can be rejected |
| stat.df | Degrees of freedom of the column factor |
| stat.SS | Sum of squares of the column factor |
| stat.MS | Mean squares for column factor |
| stat.FBlock | F statistic for factor |
| stat.PValBlock | Least probability at which the null hypothesis can be rejected |
| stat.dfBlock | Degrees of freedom for factor |

<!-- p. 16 -->

| Output variable | Description |
|---|---|
| stat.SSBlock | Sum of squares for factor |
| stat.MSBlock | Mean squares for factor |
| stat.dfError | Degrees of freedom of the errors |
| stat.SSError | Sum of squares of the errors |
| stat.MSError | Mean squares for the errors |
| stat.s | Standard deviation of the error |

COLUMN FACTOR Outputs

| Output variable | Description |
|---|---|
| stat.Fcol | F statistic of the column factor |
| stat.PValCol | Probability value of the column factor |
| stat.dfCol | Degrees of freedom of the column factor |
| stat.SSCol | Sum of squares of the column factor |
| stat.MSCol | Mean squares for column factor |

ROW FACTOR Outputs

| Output variable | Description |
|---|---|
| stat.FRow | F statistic of the row factor |
| stat.PValRow | Probability value of the row factor |
| stat.dfRow | Degrees of freedom of the row factor |
| stat.SSRow | Sum of squares of the row factor |
| stat.MSRow | Mean squares for row factor |

INTERACTION Outputs

| Output variable | Description |
|---|---|
| stat.FInteract | F statistic of the interaction |
| stat.PValInteract | Probability value of the interaction |
| stat.dfInteract | Degrees of freedom of the interaction |
| stat.SSInteract | Sum of squares of the interaction |
| stat.MSInteract | Mean squares for interaction |

<!-- p. 17 -->

ERROR Outputs

| Output variable | Description |
|---|---|
| stat.dfError | Degrees of freedom of the errors |
| stat.SSError | Sum of squares of the errors |
| stat.MSError | Mean squares for the errors |
| s | Standard deviation of the error |

<!-- p. 15 -->

Catalog > [Catalog]
