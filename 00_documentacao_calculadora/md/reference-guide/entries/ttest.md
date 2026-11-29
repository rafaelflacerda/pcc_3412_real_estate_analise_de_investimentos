---
id: "reference-guide/entries/ttest"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > tTest"
paginas: [197, 198]
palavras_chave: ["tTest", "stat.results", "stat.t", "stat.PVal", "stat.df", "stat.x", "stat.sx", "stat.n"]
categoria: "Catalog >"
anterior: "reference-guide/entries/try.md"
proximo: "reference-guide/entries/ttest-2samp.md"
---

<!-- p. 197 -->

# tTest

tTest μ0,List[,Freq[,Hypoth]] (Data list input) tTest μ0,x̄,sx,n,[Hypoth] (Summary stats input) Performs a hypothesis test for a single unknown population mean μ when the population standard deviation σ is unknown. A summary of results is stored in the stat.results variable. (See page 178.) Test H0: μ = μ0, against one of the following:

```
For Ha: μ < μ0, set Hypoth<0
For Ha: μ ≠ μ0 (default), set Hypoth=0
```

```
For Ha: μ > μ0, set Hypoth>0
```

<!-- p. 198 -->

For information on the effect of empty elements in a list, see "Empty (Void) Elements," page 253.

| Output variable | Description |
|---|---|
| stat.t | (x̄ - μ0) / (stdev / sqrt(n)) |
| stat.PVal | Smallest level of significance at which the null hypothesis can be rejected |
| stat.df | Degrees of freedom |
| stat.x̄ | Sample mean of the data sequence in List |
| stat.sx | Sample standard deviation of the data sequence |
| stat.n | Size of the sample |

<!-- p. 197 -->

Catalog > [Catalog]

<!-- p. 198 -->

Catalog > [Catalog]
