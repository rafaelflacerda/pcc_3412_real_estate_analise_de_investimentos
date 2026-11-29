---
id: "reference-guide/entries/22way"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > χ²2way"
paginas: [27, 28]
palavras_chave: ["χ²2way", "stat.results", "stat.PVal", "stat.df", "stat.ExpMat", "stat.CompMat"]
categoria: "Catalog >"
anterior: "reference-guide/entries/charpoly.md"
proximo: "reference-guide/entries/2cdf.md"
---

<!-- p. 27 -->

# χ²2way

χ22way obsMatrix

chi22way obsMatrix

Computes a χ2 test for association on the two-way table of counts in the observed matrix obsMatrix. A summary of results is stored in the stat.results variable. (page 178)

For information on the effect of empty elements in a matrix, see "Empty (Void) Elements," page 253.

| Output variable | Description |
|---|---|
| stat.χ2 | Chi square stat: sum (observed - expected)2/expected |

<!-- p. 28 -->

| Output variable | Description |
|---|---|
| stat.PVal | Smallest level of significance at which the null hypothesis can be rejected |
| stat.df | Degrees of freedom for the chi square statistics |
| stat.ExpMat | Matrix of expected elemental count table, assuming null hypothesis |
| stat.CompMat | Matrix of elemental chi square statistic contributions |

<!-- p. 27 -->

Catalog > [Catalog]
