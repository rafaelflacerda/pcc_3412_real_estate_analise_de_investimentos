---
id: "reference-guide/entries/sin"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > sin()"
paginas: [172, 173]
palavras_chave: ["sin()", "cos()"]
categoria: null
anterior: "reference-guide/entries/to-sin.md"
proximo: "reference-guide/entries/sin-1.md"
---

<!-- p. 172 -->

# sin()

sin(Expr1) ⇒ expression  
sin(List1) ⇒ list

sin(Expr1) returns the sine of the argument as an expression.

sin(List1) returns a list of the sines of all elements in List1.

Note: The argument is interpreted as a degree, gradian or radian angle, according to the current angle mode. You can use °, g, or r to override the angle mode setting temporarily.

sin(squareMatrix1) ⇒ squareMatrix

Returns the matrix sine of squareMatrix1. This is not the same as calculating the sine of each element. For information about the calculation method, refer to cos().

<!-- p. 173 -->

squareMatrix1 must be diagonalizable. The result always contains floating-point numbers.

<!-- p. 172 -->

[trig] key

In Degree angle mode:

![p0172_i01.png](../../assets/reference-guide/p0172_i01.png)

**Exemplo (transcrito):**

```
sin((π)/(4)ʳ) ⇢ (√(2))/(2)
sin(45) ⇢ (√(2))/(2)
sin({0,60,90}) ⇢ {0,(√(3))/(2),1}
```

In Gradian angle mode:

![p0172_i02.png](../../assets/reference-guide/p0172_i02.png)

**Exemplo (transcrito):**

```
sin(50) ⇢ (√(2))/(2)
```

In Radian angle mode:

![p0172_i03.png](../../assets/reference-guide/p0172_i03.png)

**Exemplo (transcrito):**

```
sin((π)/(4)) ⇢ (√(2))/(2)
sin(45°) ⇢ (√(2))/(2)
```

In Radian angle mode:

<!-- p. 173 -->

[trig] key

![p0173_i01.png](../../assets/reference-guide/p0173_i01.png)

**Exemplo (transcrito):**

```
sin([1,5,3;4,2,1;6,⁻2,1]) ⇢ [0.9424,⁻0.04542,⁻0.031999;⁻0.045492,0.949254,⁻0.020274;⁻0.048739,⁻0.00523,0.961051]
```
