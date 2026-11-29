---
id: "reference-guide/entries/cos-1"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > cos⁻¹()"
paginas: [35, 36]
palavras_chave: ["cos⁻¹()", "cos()"]
categoria: null
anterior: "reference-guide/entries/cos.md"
proximo: "reference-guide/entries/cosh.md"
---

<!-- p. 35 -->

# cos⁻¹()

cos-1()

cos-1(Expr1) ⇒ expression

<!-- p. 36 -->

cos-1()

cos-1(List1) ⇒ list

cos-1(Expr1) returns the angle whose cosine is Expr1 as an expression.

cos-1(List1) returns a list of the inverse cosines of each element of List1.

Note: The result is returned as a degree, gradian or radian angle, according to the current angle mode setting.

Note: You can insert this function from the keyboard by typing arccos(...).

cos-1(squareMatrix1) ⇒ squareMatrix

Returns the matrix inverse cosine of squareMatrix1. This is not the same as calculating the inverse cosine of each element. For information about the calculation method, refer to cos().

squareMatrix1 must be diagonalizable. The result always contains floating-point numbers.

<!-- p. 35 -->

[trig] key

In Degree angle mode:

<!-- p. 36 -->

[trig] key

![p0036_i01.png](../../assets/reference-guide/p0036_i01.png)

**Exemplo (transcrito):**

```
cos⁻¹(1) ⇢ 0
```

In Gradian angle mode:

![p0036_i02.png](../../assets/reference-guide/p0036_i02.png)

**Exemplo (transcrito):**

```
cos⁻¹(0) ⇢ 100
```

In Radian angle mode:

![p0036_i03.png](../../assets/reference-guide/p0036_i03.png)

**Exemplo (transcrito):**

```
cos⁻¹({0,0.2,0.5}) ⇢ {(π)/(2),1.36944,1.0472}
```

In Radian angle mode and Rectangular Complex Format:

![p0036_i04.png](../../assets/reference-guide/p0036_i04.png)

**Exemplo (transcrito):**

```
cos⁻¹([1,5,3;4,2,1;6,⁻2,1]) ⇢ [1.73485+0.064606·i,⁻1.49086+2.10514…;⁻0.725533+1.51594·i,0.623491+0.77836…;⁻2.08316+2.63205·i,1.79018−1.27182…]   (a segunda coluna do resultado aparece cortada na margem direita da tela)
```

To see the entire result, press ▲ and then use ◀ and ▶ tomove the cursor.
