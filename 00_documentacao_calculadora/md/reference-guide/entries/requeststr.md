---
id: "reference-guide/entries/requeststr"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > RequestStr"
paginas: [155, 156]
palavras_chave: ["RequestStr", "requestStr_demo()", "[home/on]", "[enter]"]
categoria: "Catalog >"
anterior: "reference-guide/entries/request.md"
proximo: "reference-guide/entries/return.md"
---

<!-- p. 155 -->

# RequestStr

RequestStr promptString, var[, DispFlag]

<!-- p. 156 -->

Programming command: Operates identically to the first syntax of the Request command, except that the user's response is always interpreted as a string. By contrast, the Request command interprets the response as an expression unless the user encloses it in quotation marks ("").

Note: You can use the RequestStr command within a user-defined program but not within a function.

To stop a program that contains a RequestStr command inside an infinite loop:

- Handheld: Hold down the [home/on] key and press [enter] repeatedly.

- Windows®: Hold down the F12 key and press Enter repeatedly.

- Macintosh®: Hold down the F5 key and press Enter repeatedly.

- iPad®: The app displays a prompt. You can continue waiting or cancel.

Note: See also Request, page 150.

<!-- p. 155 -->

Catalog > [Catalog]

Define a program:

<!-- p. 156 -->

Catalog > [Catalog]

Define requestStr_demo()=Prgm RequestStr "Your name:",name,0 Disp "Response has ",dim(name)," characters." EndPrgm

Run the program and type a response: requestStr_demo()

![p0156_i01.png](../../assets/reference-guide/p0156_i01.png)

**Exemplo (transcrito):**

```
(caixa de diálogo) Your name: [Frank]   botões OK, Cancel
```

Result after selecting OK (Note that the DispFlag argument of 0 omits the prompt and response from the history):

requestStr_demo()

Response has 5 characters.
