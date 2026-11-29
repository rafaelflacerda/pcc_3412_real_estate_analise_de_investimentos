---
id: "reference-guide/entries/onevar"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > OneVar"
paginas: [132, 133]
palavras_chave: ["OneVar", "stat.results", "stat.x", "stat.sx", "stat.n", "stat.MinX", "stat.Q1X", "stat.MedianX", "stat.Q3X", "stat.MaxX", "stat.SSX"]
categoria: "Catalog >"
anterior: "reference-guide/entries/nsolve.md"
proximo: "reference-guide/entries/or.md"
---

<!-- p. 132 -->

# OneVar

OneVar [1,]X[,[Freq][,Category,Include]]

OneVar [n,]X1,X2[X3[,…[,X20]]]

Calculates 1-variable statistics on up to 20 lists. A summary of results is stored in the stat.results variable. (See page 178.)

All the lists must have equal dimension except for Include.

<!-- p. 133 -->

Freq is an optional list of frequency values. Each element in Freq specifies the frequency of occurrence for each corresponding X and Y data point. The default value is 1. All elements must be integers ≥ 0.

Category is a list of numeric category codes for the corresponding X values.

Include is a list of one or more of the category codes. Only those data items whose category code is included in this list are included in the calculation.

An empty (void) element in any of the lists X, Freq, or Category results in a void for the corresponding element of all those lists. An empty element in any of the lists X1 through X20 results in a void for the corresponding element of all those lists. For more information on empty elements, see page 253.

| Output variable | Description |
|---|---|
| stat.x̄ | Mean of x values |
| stat.Σx | Sum of x values |
| stat.Σx2 | Sum of x2 values |
| stat.sx | Sample standard deviation of x |
| stat.σx | Population standard deviation of x |
| stat.n | Number of data points |
| stat.MinX | Minimum of x values |
| stat.Q1X | 1st Quartile of x |
| stat.MedianX | Median of x |
| stat.Q3X | 3rd Quartile of x |
| stat.MaxX | Maximum of x values |
| stat.SSX | Sum of squares of deviations from the mean of x |

<!-- p. 132 -->

Catalog > [Catalog]

<!-- p. 133 -->

Catalog > [Catalog]
