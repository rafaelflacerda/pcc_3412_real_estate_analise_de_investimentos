---
id: "reference-guide/empty-void-elements/empty-void-elements"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Empty (Void) Elements"
paginas: [257, 258]
palavras_chave: ["Empty (Void) Elements", "delVoid()", "isVoid()", "[ctrl]"]
anterior: "reference-guide/ti-nspiretm-cx-ii-draw-commands/default-view-and-settings.md"
proximo: "reference-guide/shortcuts-for-entering-math-expressions/shortcuts-for-entering-math-expressions.md"
---

<!-- p. 257 -->

# Empty (Void) Elements

When analyzing real-world data, you might not always have a complete data set. TI-Nspire™ CAS Software allows empty, or void, data elements so you can proceed with the nearly complete data rather than having to start over or discard the incomplete cases.

You can find an example of data involving empty elements in the Lists & Spreadsheet chapter, under "Graphing spreadsheet data."

The delVoid() function lets you remove empty elements from a list. The isVoid() function lets you test for an empty element. For details, see delVoid(), page 50, and isVoid(), page 96.

Note: To enter an empty element manually in a math expression, type "_" or the keyword void. The keyword void is automatically converted to a "_" symbol when the expression is evaluated. To type "_" on the handheld, press [ctrl] [space].

### Calculations involving void elements

The majority of calculations involving a void input will produce a void result. See special cases below.

![p0257_i01.png](../../assets/reference-guide/p0257_i01.png)

### List arguments containing void elements

The following functions and commands ignore (skip) void elements found in list arguments.

![p0257_i02.png](../../assets/reference-guide/p0257_i02.png)

count, countIf, cumulativeSum, freqTable►list, frequency, max, mean, median, product, stDevPop, stDevSamp, sum, sumIf, varPop, and varSamp, as well as regression calculations, OneVar, TwoVar, and FiveNumSummary statistics, confidence intervals, and stat tests

SortA and SortD move all void elements within the first argument to the bottom.

![p0257_i03.png](../../assets/reference-guide/p0257_i03.png)

<!-- p. 258 -->

List arguments containing void elements

![p0258_i01.png](../../assets/reference-guide/p0258_i01.png)

In regressions, a void in an X or Y list introduces a void for the corresponding element of the residual.

![p0258_i02.png](../../assets/reference-guide/p0258_i02.png)

An omitted category in regressions introduces a void for the corresponding element of the residual.

![p0258_i03.png](../../assets/reference-guide/p0258_i03.png)

A frequency of 0 in regressions introduces a void for the corresponding element of the residual.

![p0258_i04.png](../../assets/reference-guide/p0258_i04.png)
