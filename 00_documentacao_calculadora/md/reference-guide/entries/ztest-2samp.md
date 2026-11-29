---
id: "reference-guide/entries/ztest-2samp"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > zTest_2Samp"
paginas: [213, 214]
palavras_chave: ["zTest_2Samp", "stat.results", "stat.z", "stat.PVal", "stat.x", "stat.sx1", "stat.sx2", "stat.n1", "stat.n2"]
categoria: "Catalog >"
anterior: "reference-guide/entries/ztest-2prop.md"
proximo: "reference-guide/entries/_intro-symbols.md"
---

<!-- p. 213 -->

# zTest_2Samp

zTest_2Samp σ1,σ2 ,List1,List2[,Freq1[,Freq2 [,Hypoth]]]

<!-- p. 214 -->

```
(Data list input) zTest_2Samp σ1,σ2,x̄1,n1,x̄2,n2[,Hypoth] (Summary stats input) Computes a two-sample z test. A summary of results is stored in the stat.results variable. (See page 178.) Test H0: μ1 = μ2, against one of the following: For Ha: μ1 < μ2, set Hypoth<0 For Ha: μ1 ≠ μ2 (default), set Hypoth=0 For Ha: μ1 > μ2, Hypoth>0 For information on the effect of empty elements in a list, see "Empty (Void) Elements," page 253.
```

| Output variable | Description |
|---|---|
| stat.z | Standard normal value computed for the difference of means |
| stat.PVal | Smallest level of significance at which the null hypothesis can be rejected |
| stat.x̄1, stat.x̄2 | Sample means of the data sequences in List1 and List2 |
| stat.sx1, stat.sx2 | Sample standard deviations of the data sequences in List1 and List2 |
| stat.n1, stat.n2 | Size of the samples |

<!-- p. 213 -->

Catalog > [Catalog]

<!-- p. 214 -->

Catalog > [Catalog]
