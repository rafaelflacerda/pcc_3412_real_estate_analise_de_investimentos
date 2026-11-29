---
id: "reference-guide/entries/twovar"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > TwoVar"
paginas: [200, 201, 202]
palavras_chave: ["TwoVar", "stat.results", "stat.x", "stat.sx", "stat.n", "stat.sy", "stat.r", "stat.MinX", "stat.Q1X", "stat.MedianX", "stat.Q3X", "stat.MaxX"]
categoria: "Catalog >"
anterior: "reference-guide/entries/tvmpv.md"
proximo: "reference-guide/entries/unitv.md"
---

<!-- p. 200 -->

# TwoVar

TwoVar X, Y[, [Freq][, Category, Include]]

<!-- p. 201 -->

Calculates the TwoVar statistics. A summary of results is stored in the stat.results variable. (See page 178.)

All the lists must have equal dimension except for Include.

X and Y are lists of independent and dependent variables.

Freq is an optional list of frequency values. Each element in Freq specifies the frequency of occurrence for each corresponding X and Y data point. The default value is 1. All elements must be integers ≥ 0.

Category is a list of numeric category codes for the corresponding X and Y data.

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
| stat.ȳ | Mean of y values |
| stat.Σy | Sum of y values |
| stat.Σy2 | Sum of y2 values |
| stat.sy | Sample standard deviation of y |
| stat.σy | Population standard deviation of y |

<!-- p. 202 -->

| Output variable | Description |
|---|---|
| stat.Σxy | Sum of x·y values |
| stat.r | Correlation coefficient |
| stat.MinX | Minimum of x values |
| stat.Q1X | 1st Quartile of x |
| stat.MedianX | Median of x |
| stat.Q3X | 3rd Quartile of x |
| stat.MaxX | Maximum of x values |
| stat.MinY | Minimum of y values |
| stat.Q1Y | 1st Quartile of y |
| stat.MedY | Median of y |
| stat.Q3Y | 3rd Quartile of y |
| stat.MaxY | Maximum of y values |
| stat.Σ(x-x̄)2 | Sum of squares of deviations from the mean of x |
| stat.Σ(y-ȳ)2 | Sum of squares of deviations from the mean of y |

<!-- p. 200 -->

Catalog > [Catalog]

<!-- p. 201 -->

Catalog > [Catalog]
