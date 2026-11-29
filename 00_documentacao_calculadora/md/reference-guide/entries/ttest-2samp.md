---
id: "reference-guide/entries/ttest-2samp"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > tTest_2Samp"
paginas: [198, 199]
palavras_chave: ["tTest_2Samp", "stat.results", "stat.t", "stat.PVal", "stat.df", "stat.x", "stat.sx1", "stat.sx2", "stat.n1", "stat.n2", "stat.sp"]
categoria: "Catalog >"
anterior: "reference-guide/entries/ttest.md"
proximo: "reference-guide/entries/tvmfv.md"
---

<!-- p. 198 -->

# tTest_2Samp

```
tTest_2Samp List1,List2[,Freq1[,Freq2[,Hypoth [,Pooled]]]] (Data list input) tTest_2Samp x̄1,sx1,n1,x̄2,sx2,n2[,Hypoth[,Pooled]] (Summary stats input) Computes a two-sample t test. A summary of results is stored in the stat.results variable. (See page 178.) Test H0: μ1 = μ2, against one of the following: For Ha: μ1< μ2, set Hypoth<0 For Ha: μ1≠ μ2 (default), set Hypoth=0 For Ha: μ1> μ2, set Hypoth>0 Pooled=1 pools variances Pooled=0 does not pool variances For information on the effect of empty elements in a list, see "Empty (Void) Elements," page 253.
```

| Output variable | Description |
|---|---|
| stat.t | Standard normal value computed for the difference of means |
| stat.PVal | Smallest level of significance at which the null hypothesis can be rejected |
| stat.df | Degrees of freedom for the t-statistic |
| stat.x̄1, stat.x̄2 | Sample means of the data sequences in List 1 and List 2 |

<!-- p. 199 -->

| Output variable | Description |
|---|---|
| stat.sx1, stat.sx2 | Sample standard deviations of the data sequences in List 1 and List 2 |
| stat.n1, stat.n2 | Size of the samples |
| stat.sp | The pooled standard deviation. Calculated when Pooled=1. |

<!-- p. 198 -->

Catalog > [Catalog]
