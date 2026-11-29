---
id: "reference-guide/entries/prodseq-2"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Symbols > Π() (prodSeq)"
paginas: [229]
palavras_chave: ["Π() (prodSeq)"]
categoria: "Catalog >"
anterior: "reference-guide/entries/square-root.md"
proximo: "reference-guide/entries/sumseq-2.md"
---

<!-- p. 229 -->

# Π() (prodSeq)

Π(Expr1, Var, Low, High) ⇒ expression

Note: You can insert this function from the keyboard by typing prodSeq(...).

Evaluates Expr1 for each value of Var from Low to High, and returns the product of the results.

Note: See also Product template (Π), page 5.

Π(Expr1, Var, Low, Low-1) ⇒ 1

Π(Expr1, Var, Low, High) ⇒ 1/Π (Expr1, Var, High+1, Low-1) if High < Low-1

The product formulas used are derived from the following reference:

Ronald L. Graham, Donald E. Knuth, and Oren Patashnik. Concrete Mathematics: A Foundation for Computer Science. Reading, Massachusetts: Addison-Wesley, 1994.

Catalog > [Catalog]

![p0229_i01.png](../../assets/reference-guide/p0229_i01.png)

*(exemplo não transcrito)*

![p0229_i02.png](../../assets/reference-guide/p0229_i02.png)

*(exemplo não transcrito)*

![p0229_i03.png](../../assets/reference-guide/p0229_i03.png)

*(exemplo não transcrito)*
