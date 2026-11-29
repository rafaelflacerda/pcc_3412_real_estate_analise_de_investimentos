---
id: "reference-guide/entries/2gof"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > χ²GOF"
paginas: [28, 29]
palavras_chave: ["χ²GOF", "stat.results", "stat.PVal", "stat.df", "stat.CompList"]
categoria: "Catalog >"
anterior: "reference-guide/entries/2cdf.md"
proximo: "reference-guide/entries/2pdf.md"
---

<!-- p. 28 -->

# χ²GOF

χ2GOF obsList,expList,df

chi2GOF obsList,expList,df

Performs a test to confirm that sample data is from a population that conforms to a specified distribution. obsList is a list of counts and must contain integers. A summary of results is stored in the stat.results variable. (See page 178.)

For information on the effect of empty elements in a list, see "Empty (Void) Elements," page 253.

| Output variable | Description |
|---|---|
| stat.χ2 | Chi square stat: sum((observed - expected)2/expected |
| stat.PVal | Smallest level of significance at which the null hypothesis can be rejected |

<!-- p. 29 -->

| Output variable | Description |
|---|---|
| stat.df | Degrees of freedom for the chi square statistics |
| stat.CompList | Elemental chi square statistic contributions |

<!-- p. 28 -->

Catalog > [Catalog]
