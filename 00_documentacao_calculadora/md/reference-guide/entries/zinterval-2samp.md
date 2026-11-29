---
id: "reference-guide/entries/zinterval-2samp"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > zInterval_2Samp"
paginas: [211, 212]
palavras_chave: ["zInterval_2Samp", "stat.results", "stat.CLower", "stat.CUpper", "stat.x", "stat.ME", "stat.n1", "stat.n2", "stat.r1", "stat.r2"]
categoria: "Catalog >"
anterior: "reference-guide/entries/zinterval-2prop.md"
proximo: "reference-guide/entries/ztest.md"
---

<!-- p. 211 -->

# zInterval_2Samp

zInterval_2Samp σ1,σ2 ,List1,List2[,Freq1[,Freq2,

[CLevel]]]

(Data list input)

zInterval_2Samp σ1,σ2,x̄1,n1,x̄2,n2[,CLevel]

(Summary stats input)

Computes a two-sample z confidence interval. A summary of results is stored in the stat.results variable. (See page 178.)

For information on the effect of empty elements in a list, see "Empty (Void) Elements," page 253.

| Output variable | Description |
|---|---|
| stat.CLower, stat.CUpper | Confidence interval containing confidence level probability of distribution |
| stat.x̄1-x̄2 | Sample means of the data sequences from the normal random distribution |

<!-- p. 212 -->

| Output variable | Description |
|---|---|
| stat.ME | Margin of error |
| stat.x̄1, stat.x̄2 | Sample means of the data sequences from the normal random distribution |
| stat.σx1, stat.σx2 | Sample standard deviations for List 1 and List 2 |
| stat.n1, stat.n2 | Number of samples in data sequences |
| stat.r1, stat.r2 | Known population standard deviations for data sequence List 1 and List 2 |

<!-- p. 211 -->

Catalog > [Catalog]
