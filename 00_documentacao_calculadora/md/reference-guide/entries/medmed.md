---
id: "reference-guide/entries/medmed"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > MedMed"
paginas: [117, 118]
palavras_chave: ["MedMed", "stat.results", "stat.RegEqn", "stat.m", "stat.b", "stat.Resid", "stat.XReg", "stat.YReg", "stat.FreqReg"]
categoria: "Catalog >"
anterior: "reference-guide/entries/median.md"
proximo: "reference-guide/entries/mid.md"
---

<!-- p. 117 -->

# MedMed

MedMed X,Y [, Freq] [, Category, Include]]

Computes the median-median line y = (m·x+b) on lists X and Y with frequency Freq. A summary of results is stored in the stat.results variable. (See page 178.)

All the lists must have equal dimension except for Include.

X and Y are lists of independent and dependent variables.

Freq is an optional list of frequency values. Each element in Freq specifies the frequency of occurrence for each corresponding X and Y data point. The default value is 1. All elements must be integers ≥ 0.

Category is a list of category codes for the corresponding X and Y data.

<!-- p. 118 -->

Include is a list of one or more of the category codes. Only those data items whose category code is included in this list are included in the calculation.

For information on the effect of empty elements in a list, see "Empty (Void) Elements," page 253.

| Output variable | Description |
|---|---|
| stat.RegEqn | Median-median line equation: m·x+b |
| stat.m, stat.b | Model coefficients |
| stat.Resid | Residuals from the median-median line |
| stat.XReg | List of data points in the modified X List actually used in the regression based on restrictions of Freq, Category List, and Include Categories |
| stat.YReg | List of data points in the modified Y List actually used in the regression based on restrictions of Freq, Category List, and Include Categories |
| stat.FreqReg | List of frequencies corresponding to stat.XReg and stat.YReg |

<!-- p. 117 -->

Catalog > [Catalog]

<!-- p. 118 -->

Catalog > [Catalog]
