---
id: "reference-guide/entries/tinterval-2samp"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > tInterval_2Samp"
paginas: [194]
palavras_chave: ["tInterval_2Samp", "stat.results", "stat.CLower", "stat.CUpper", "stat.x", "stat.ME", "stat.df", "stat.n1", "stat.n2", "stat.sp"]
categoria: "Catalog >"
anterior: "reference-guide/entries/tinterval.md"
proximo: "reference-guide/entries/tmpcnv.md"
---

<!-- p. 194 -->

# tInterval_2Samp

```
tInterval_2Samp List1,List2[,Freq1[,Freq2[,CLevel [,Pooled]]]] (Data list input) tInterval_2Samp x̄1,sx1,n1,x̄2,sx2,n2[,CLevel [,Pooled]] (Summary stats input)
```

Computes a two-sample t confidence interval. A summary of results is stored in the stat.results variable. (See page 178.)

Pooled=1 pools variances; Pooled=0 does not pool variances.

For information on the effect of empty elements in a list, see "Empty (Void) Elements," page 253.

| Output variable | Description |
|---|---|
| stat.CLower, stat.CUpper | Confidence interval containing confidence level probability of distribution |
| stat.x̄1-x̄2 | Sample means of the data sequences from the normal random distribution |
| stat.ME | Margin of error |
| stat.df | Degrees of freedom |
| stat.x̄1, stat.x̄2 | Sample means of the data sequences from the normal random distribution |
| stat.σx1, stat.σx2 | Sample standard deviations for List 1 and List 2 |
| stat.n1, stat.n2 | Number of samples in data sequences |
| stat.sp | The pooled standard deviation. Calculated when Pooled = YES |

Catalog > [Catalog]
