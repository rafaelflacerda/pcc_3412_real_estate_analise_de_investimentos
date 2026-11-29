---
id: "reference-guide/entries/comdenom"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > comDenom()"
paginas: [30, 31]
palavras_chave: ["comDenom()", "factor()", "comden()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/colnorm.md"
proximo: "reference-guide/entries/completesquare.md"
---

<!-- p. 30 -->

# comDenom()

comDenom(Expr1[,Var]) ⇒ expression  
comDenom(List1[,Var]) ⇒ list

comDenom(Matrix1[,Var]) ⇒ matrix

comDenom(Expr1) returns a reduced ratio of a fully expanded numerator over a fully expanded denominator.

<!-- p. 31 -->

comDenom(Expr1,Var) returns a reduced ratio of numerator and denominator expanded with respect to Var. The terms and their factors are sorted with Var as the main variable. Similar powers of Var are collected. There might be some incidental factoring of the collected coefficients. Compared to omitting Var, this often saves time, memory, and screen space, while making the expression more comprehensible. It also makes subsequent operations on the result faster and less likely to exhaust memory.

If Var does not occur in Expr1, comDenom(Expr1,Var) returns a reduced ratio of an unexpanded numerator over an unexpanded denominator. Such results usually save even more time, memory, and screen space. Such partially factored results also make subsequent operations on the result much faster and much less likely to exhaust memory.

Even when there is no denominator, the comden function is often a fast way to achieve partial factorization if factor() is too slow or if it exhausts memory.

Hint: Enter this comden() function definition and routinely try it as an alternative to comDenom() and factor().

<!-- p. 30 -->

Catalog > [Catalog]

![p0030_i04.png](../../assets/reference-guide/p0030_i04.png)

*(exemplo não transcrito)*

<!-- p. 31 -->

Catalog > [Catalog]

![p0031_i01.png](../../assets/reference-guide/p0031_i01.png)

*(exemplo não transcrito)*

![p0031_i02.png](../../assets/reference-guide/p0031_i02.png)

*(exemplo não transcrito)*

![p0031_i03.png](../../assets/reference-guide/p0031_i03.png)

*(exemplo não transcrito)*
