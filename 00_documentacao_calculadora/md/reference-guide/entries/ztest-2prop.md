---
id: "reference-guide/entries/ztest-2prop"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > zTest_2Prop"
paginas: [213]
palavras_chave: ["zTest_2Prop", "stat.results", "stat.z", "stat.PVal", "stat.p", "stat.n1", "stat.n2"]
categoria: "Catalog >"
anterior: "reference-guide/entries/ztest-1prop.md"
proximo: "reference-guide/entries/ztest-2samp.md"
---

<!-- p. 213 -->

# zTest_2Prop

```
zTest_2Prop x1,n1,x2,n2[,Hypoth]
Computes a two-proportion z test. A summary of
results is stored in the stat.results variable. (See page 178.)
x1 and x2 are non-negative integers.
Test H0: p1 = p2, against one of the following:
For Ha: p1 > p2, set Hypoth>0
For Ha: p1 ≠ p2 (default), set Hypoth=0
For Ha: p < p0, set Hypoth<0
For information on the effect of empty elements in a
list, see "Empty (Void) Elements," page 253.
```

| Output variable | Description |
|---|---|
| stat.z | Standard normal value computed for the difference of proportions |
| stat.PVal | Smallest level of significance at which the null hypothesis can be rejected |
| stat.p̂1 | First sample proportion estimate |
| stat.p̂2 | Second sample proportion estimate |
| stat.p̂ | Pooled sample proportion estimate |
| stat.n1, stat.n2 | Number of samples taken in trials 1 and 2 |

Catalog > [Catalog]
