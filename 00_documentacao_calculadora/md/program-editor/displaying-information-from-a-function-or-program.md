---
id: "program-editor/displaying-information-from-a-function-or-program"
manual: "TI-Nspire Program Editor Guidebook"
caminho: "Getting Started with the Program Editor > Displaying Information from a Function or Program"
paginas: [17, 18, 19]
palavras_chave: ["Displaying Information from a Function or Program", "prgm2()", "sample()"]
anterior: "program-editor/getting-values-into-a-program.md"
proximo: "program-editor/using-local-variables.md"
---

<!-- p. 17 -->

# Displaying Information from a Function or Program

A running function or program does not display intermediate calculated results unless you include a command to display them. This is an important difference between performing a calculation on the entry line and performing it in a function or program.

The following calculations, for example, do not display a result in a function or program (although they do from the entry line).

<!-- p. 18 -->

![p0018_i01.png](../assets/program-editor/p0018_i01.png)

**Exemplo (transcrito):**

```
Define prgm2()=
Prgm
x:=12·6
cos(π/4)
EndPrgm
```

### Displaying Information in the History

You can use the Disp command in a program or function to display information, including intermediate results, in the history.

![p0018_i02.png](../assets/program-editor/p0018_i02.png)

**Exemplo (transcrito):**

```
Define prgm2()=
Prgm
Disp 12·6
Disp "Result: ",cos(π/4)
EndPrgm
```

### Displaying Information in a Dialog Box

You can use the Text command to pause a running program and display information in a dialog box. The user clicks OK to continue or clicks Cancel to stop the program.

You cannot use the Text command in a function.

![p0018_i03.png](../assets/program-editor/p0018_i03.png)

**Exemplo (transcrito):**

```
Define sample()=
Prgm
Text "Area=" & area
EndPrgm
```

<!-- p. 19 -->

Note: Displaying a result with Disp or Text does not store that result. If you expect to refer later to a result, store it to a global variable.

![p0019_i01.png](../assets/program-editor/p0019_i01.png)

**Exemplo (transcrito):**

```
Define sample()=
Prgm
cos(π/4)→maximum
Disp maximum
EndPrgm
```

![p0019_i02.png](../assets/program-editor/p0019_i02.png)

**Exemplo (transcrito):**

```
sample()
    0.707107
    ⇢ Done
```
