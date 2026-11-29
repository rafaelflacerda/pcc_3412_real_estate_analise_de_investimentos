---
id: "reference-guide/entries/request"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > Request"
paginas: [154, 155]
palavras_chave: ["Request", "func()", "request_demo()", "polynomial()", "[home/on]", "[enter]"]
categoria: "Catalog >"
anterior: "reference-guide/entries/remain.md"
proximo: "reference-guide/entries/requeststr.md"
---

<!-- p. 154 -->

# Request

Request promptString, var[, DispFlag [, statusVar]]

Request promptString, func(arg1, ...argn) [, DispFlag [, statusVar]]

Programming command: Pauses the program and displays a dialog box containing the message promptString and an input box for the user's response.

When the user types a response and clicks OK, the contents of the input box are assigned to variable var.

If the user clicks Cancel, the program proceeds without accepting any input. The program uses the previous value of var if var was already defined.

The optional DispFlag argument can be any expression.

- If DispFlag is omitted or evaluates to 1, the prompt message and user's response are displayed in the Calculator history.

- If DispFlag evaluates to 0, the prompt and response are not displayed in the history.

<!-- p. 155 -->

The optional statusVar argument gives the program a way to determine how the user dismissed the dialog box. Note that statusVar requires the DispFlag argument.

- If the user clicked OK or pressed Enter or Ctrl+Enter, variable statusVar is set to a value of 1.

- Otherwise, variable statusVar is set to a value of 0.

The func() argument allows a program to store the user's response as a function definition. This syntax operates as if the user executed the command:

Define func(arg1, ...argn) = user's response

The program can then use the defined function func(). The promptString should guide the user to enter an appropriate user's response that completes the function definition.

Note: You can use the Request command within a user-defined program but not within a function.

To stop a program that contains a Request command inside an infinite loop:

- Handheld: Hold down the [home/on] key and press [enter] repeatedly.

- Windows®: Hold down the F12 key and press Enter repeatedly.

- Macintosh®: Hold down the F5 key and press Enter repeatedly.

- iPad®: The app displays a prompt. You can continue waiting or cancel.

Note: See also RequestStr, page 151.

<!-- p. 154 -->

Catalog > [Catalog]

Define a program:

```
Define request_demo()=Prgm
    Request "Radius: ",r
    Disp "Area = ",pi*r^2
EndPrgm
```

Run the program and type a response:

request_demo()

![p0154_i03.png](../../assets/reference-guide/p0154_i03.png)

**Exemplo (transcrito):**

```
(caixa de diálogo) Radius: [6/2]   botões OK, Cancel
```

Result after selecting OK:

Radius: 6/2

Area= 28.2743

<!-- p. 155 -->

Catalog > [Catalog]

```
Define a program:
Define polynomial()=Prgm
    Request "Enter a polynomial in x:",p(x)
    Disp "Real roots are:",polyRoots(p(x),x)
EndPrgm
```

Run the program and type a response: polynomial()

![p0155_i01.png](../../assets/reference-guide/p0155_i01.png)

**Exemplo (transcrito):**

```
(caixa de diálogo) Enter a polynomial in x: [x^3+3x+1]   botões OK, Cancel
```

Result after entering x^3+3x+1 and selecting OK:

Real roots are: {-0.322185}
