---
id: "reference-guide/entries/cos"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > cos()"
paginas: [34, 35]
palavras_chave: ["cos()"]
categoria: null
anterior: "reference-guide/entries/to-cos.md"
proximo: "reference-guide/entries/cos-1.md"
---

<!-- p. 34 -->

# cos()

cos(Expr1) ⇒ expression

cos(List1) ⇒ list

cos(Expr1) returns the cosine of the argument as an expression.

cos(List1) returns a list of the cosines of all elements in List1.

Note: The argument is interpreted as a degree, gradian or radian angle, according to the current angle mode setting. You can use °, G, or r to override the angle mode temporarily.

<!-- p. 35 -->

cos(squareMatrix1) ⇒ squareMatrix

Returns the matrix cosine of squareMatrix1. This is not the same as calculating the cosine of each element.

When a scalar function f(A) operates on squareMatrix1 (A), the result is calculated by the algorithm:

Compute the eigenvalues (λi) and eigenvectors (Vi) of A.

squareMatrix1 must be diagonalizable. Also, it cannot have symbolic variables that have not been assigned a value.

Form the matrices:

![p0035_i02.png](../../assets/reference-guide/p0035_i02.png)

*(exemplo não transcrito)*

Then A = X B X-1 and f(A) = X f(B) X-1. For example, cos(A) = X cos(B) X-1 where:

cos(B) =

![p0035_i03.png](../../assets/reference-guide/p0035_i03.png)

*(exemplo não transcrito)*

All computations are performed using floating-point arithmetic.

<!-- p. 34 -->

[trig] key

In Degree angle mode:

![p0034_i02.png](../../assets/reference-guide/p0034_i02.png)

*(exemplo não transcrito)*

In Gradian angle mode:

![p0034_i03.png](../../assets/reference-guide/p0034_i03.png)

*(exemplo não transcrito)*

<!-- p. 35 -->

[trig] key

In Radian angle mode:

![p0035_i01.png](../../assets/reference-guide/p0035_i01.png)

*(exemplo não transcrito)*

In Radian angle mode:

![p0035_i04.png](../../assets/reference-guide/p0035_i04.png)

*(exemplo não transcrito)*
