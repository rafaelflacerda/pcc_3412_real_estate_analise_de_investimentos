---
id: "reference-guide/entries/interpolate"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > interpolate ()"
paginas: [97]
palavras_chave: ["interpolate ()", "interpolate()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/integral.md"
proximo: "reference-guide/entries/inv2.md"
---

<!-- p. 97 -->

# interpolate ()

interpolate(xValue, xList, yList, yPrimeList) ⇒ list

This function does the following:

Given xList, yList=f(xList), and yPrimeList=f'(xList) for some unknown function f, a cubic interpolant is used to approximate the function f at xValue. It is assumed that xList is a list of monotonically increasing or decreasing numbers, but this function may return a value even when it is not. This function walks through xList looking for an interval [xList[i], xList[i+1]] that contains xValue. If it finds such an interval, it returns an interpolated value for f (xValue); otherwise, it returns undef.

xList, yList, and yPrimeList must be of equal dimension ≥ 2 and contain expressions that simplify to numbers.

xValue can be an undefined variable, a number, or a list of numbers.

Catalog > [Catalog]

Differential equation: y'=-3·y+6·t+5 and y(0)=5

![p0097_i01.png](../../assets/reference-guide/p0097_i01.png)

*(exemplo não transcrito)*

To see the entire result, press ▲ and then use ◀ and ▶ tomove the cursor.

Use the interpolate() function to calculate the function values for the xvaluelist:

![p0097_i02.png](../../assets/reference-guide/p0097_i02.png)

*(exemplo não transcrito)*
