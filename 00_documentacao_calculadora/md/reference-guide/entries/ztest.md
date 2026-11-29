---
id: "reference-guide/entries/ztest"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > zTest"
paginas: [212]
palavras_chave: ["zTest", "stat.results", "stat.z", "stat.P", "stat.x", "stat.sx", "stat.n"]
categoria: "Catalog >"
anterior: "reference-guide/entries/zinterval-2samp.md"
proximo: "reference-guide/entries/ztest-1prop.md"
---

<!-- p. 212 -->

# zTest

```
zTest μ0,σ,List,[Freq[,Hypoth]] (Data list input) zTest μ0,σ,x̄,n[,Hypoth] (Summary stats input) Performs a z test with frequency freqlist. A summary of results is stored in the stat.results variable. (See page 178.) Test H0: μ = μ0, against one of the following: For Ha: μ < μ0, set Hypoth<0 For Ha: μ ≠ μ0 (default), set Hypoth=0 For Ha: μ > μ0, set Hypoth>0 For information on the effect of empty elements in a list, see "Empty (Void) Elements," page 253.
```

| Output variable | Description |
|---|---|
| stat.z | (x̄ - μ0) / (σ / sqrt(n)) |
| stat.P Value | Least probability at which the null hypothesis can be rejected |
| stat.x̄ | Sample mean of the data sequence in List |
| stat.sx | Sample standard deviation of the data sequence. Only returned for Data input. |
| stat.n | Size of the sample |

Catalog > [Catalog]
