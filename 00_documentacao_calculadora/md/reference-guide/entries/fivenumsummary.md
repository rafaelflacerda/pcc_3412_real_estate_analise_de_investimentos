---
id: "reference-guide/entries/fivenumsummary"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > FiveNumSummary"
paginas: [75, 76]
palavras_chave: ["FiveNumSummary", "stat.results", "stat.MinX", "stat.Q1X", "stat.MedianX", "stat.Q3X", "stat.MaxX"]
categoria: "Catalog >"
anterior: "reference-guide/entries/fill.md"
proximo: "reference-guide/entries/floor.md"
---

<!-- p. 75 -->

# FiveNumSummary

FiveNumSummary X[,[Freq][,Category,Include]]

Provides an abbreviated version of the 1-variable statistics on list X. A summary of results is stored in the stat.results variable. (See page 178.)

X represents a list containing the data.

Freq is an optional list of frequency values. Each element in Freq specifies the frequency of occurrence for each corresponding X and Y data point. The default value is 1.

Category is a list of numeric category codes for the corresponding X data.

Include is a list of one or more of the category codes. Only those data items whose category code is included in this list are included in the calculation.

An empty (void) element in any of the lists X, Freq, or Category results in a void for the corresponding element of all those lists. For more information on empty elements, see page 253.

<!-- p. 76 -->

| Output variable | Description |
|---|---|
| stat.MinX | Minimum of x values. |
| stat.Q1X | 1st Quartile of x. |
| stat.MedianX | Median of x. |
| stat.Q3X | 3rd Quartile of x. |
| stat.MaxX | Maximum of x values. |

<!-- p. 75 -->

Catalog > [Catalog]
