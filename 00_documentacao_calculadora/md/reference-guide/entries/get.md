---
id: "reference-guide/entries/get"
manual: "TI-Nspire CAS Reference Guide"
caminho: "Alphabetical Listing > Get"
paginas: [83, 84]
palavras_chave: ["Get", "func()"]
categoria: null
anterior: "reference-guide/entries/geompdf.md"
proximo: "reference-guide/entries/getdenom.md"
---

<!-- p. 83 -->

# Get

Get [promptString,] var[, statusVar]

Get [promptString,] func(arg1, ...argn) [, statusVar]

Programming command: Retrieves a value from a connected TI-Innovator™ Hub and assigns the value to variable var.

The value must be requested:

- In advance, through a Send "READ ..." command.

- or -

- By embedding a "READ ..." request as the optional promptString argument. This method lets you use a single command to request the value and retrieve it.

<!-- p. 84 -->

Implicit simplification takes place. For example, a received string of "123" is interpreted as a numeric value. To preserve the string, use GetStr instead of Get.

If you include the optional argument statusVar, it is assigned a value based on the success of the operation. A value of zero means that no data was received.

In the second syntax, the func() argument allows a program to store the received string as a function definition. This syntax operates as if the program executed the command:

Define func(arg1, ...argn) = received string

The program can then use the defined function func().

Note: You can use the Get command within a user-defined program but not within a function.

Note: See also GetStr, page 86 and Send, page 159.

<!-- p. 83 -->

Hub Menu

Example: Request the current value of the hub's built-in light-level sensor. Use Get to retrieve the value and assign it to variable lightval.

![p0083_i01.png](../../assets/reference-guide/p0083_i01.png)

*(exemplo não transcrito)*

Embed the READ request within the Get command.

![p0083_i02.png](../../assets/reference-guide/p0083_i02.png)

*(exemplo não transcrito)*

<!-- p. 84 -->

Hub Menu
