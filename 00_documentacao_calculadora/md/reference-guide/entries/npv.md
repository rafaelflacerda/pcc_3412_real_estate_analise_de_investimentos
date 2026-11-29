---
id: "reference-guide/entries/npv"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > npv()"
paginas: [131]
palavras_chave: ["npv()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/npr.md"
proximo: "reference-guide/entries/nsolve.md"
---

<!-- p. 131 -->

# npv()

npv(InterestRate,CFO,CFList [,CFFreq])

Financial function that calculates net present value; the sum of the present values for the cash inflows and outflows. A positive result for npv indicates a profitable investment.

InterestRate is the rate by which to discount the cash flows (the cost of money) over one period.

CF0 is the initial cash flow at time 0; it must be a real number.

CFList is a list of cash flow amounts after the initial cash flow CF0.

CFFreq is a list in which each element specifies the frequency of occurrence for a grouped (consecutive) cash flow amount, which is the corresponding element of CFList. The default is 1; if you enter values, they must be positive integers < 10,000.

Catalog > [Catalog]

![p0131_i02.png](../../assets/reference-guide/p0131_i02.png)

*(exemplo não transcrito)*
