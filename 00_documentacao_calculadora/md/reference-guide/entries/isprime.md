---
id: "reference-guide/entries/isprime"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > isPrime()"
paginas: [100]
palavras_chave: ["isPrime()", "factor()"]
categoria: "Catalog >"
anterior: "reference-guide/entries/irr.md"
proximo: "reference-guide/entries/isvoid.md"
---

<!-- p. 100 -->

# isPrime()

isPrime(Number) ⇒ Boolean constant expression

Returns true or false to indicate if number is a whole number ≥ 2 that is evenly divisible only by itself and 1.

If Number exceeds about 306 digits and has no factors ≤1021, isPrime(Number) displays an error message.

If you merely want to determine if Number is prime, use isPrime() instead of factor(). It is much faster, particularly if Number is not prime and has a second-largest factor that exceeds about five digits.

Note for entering the example: For instructions on entering multi-line program and function definitions, refer to the Calculator section of your product guidebook.

Catalog > [Catalog]

![p0100_i01.png](../../assets/reference-guide/p0100_i01.png)

*(exemplo não transcrito)*

Function to find the next prime after a specified number:

![p0100_i02.png](../../assets/reference-guide/p0100_i02.png)

*(exemplo não transcrito)*
