---
id: "program-editor/using-local-variables"
manual: "TI-Nspire Program Editor Guidebook"
caminho: "Getting Started with the Program Editor > Using Local Variables"
paginas: [19, 20, 21]
palavras_chave: ["Using Local Variables", "loop_prog()"]
anterior: "program-editor/displaying-information-from-a-function-or-program.md"
proximo: "program-editor/differences-between-functions-and-programs.md"
---

<!-- p. 19 -->

# Using Local Variables

A local variable is a temporary variable that exists only while a user-defined function is being evaluated or a user-defined program is running.

### Example of a Local Variable

The following program segment shows a For...EndFor loop (which is discussed later in this module). The variable i is the loop counter. In most cases, the variable i is used only while the program is running.

<!-- p. 20 -->

![p0020_i01.png](../assets/program-editor/p0020_i01.png)

**Exemplo (transcrito):**

```
Define loop_prog()=
Prgm
Local i
For i,0,5,1
  Disp i
EndFor
Disp i
EndPrgm
```

❶ Declares variable i as local.

![p0020_v03.png](../assets/program-editor/p0020_v03.png)

Note: When possible, declare as local any variable that is used only within the program and does not need to be available after the program stops.

### What Causes an Undefined Variable Error Message?

An Undefined variable error message is displayed when you evaluate a user-defined function or run a user-defined program that references a local variable that is not initialized (assigned a value).

### For example:

![p0020_i02.png](../assets/program-editor/p0020_i02.png)

**Exemplo (transcrito):**

```
Define fact(n)=
Func
Local m
While n>1
  n·m→m: n−1→n
EndWhile
Return m
EndFunc
```

❶ Local variable m is not assigned an initial value.

![p0020_v04.png](../assets/program-editor/p0020_v04.png)

### Initialize Local Variables

All local variables must be assigned an initial value before they are referenced.

<!-- p. 21 -->

![p0021_i01.png](../assets/program-editor/p0021_i01.png)

**Exemplo (transcrito):**

```
Define fact(n)=
Func
Local m: 1→m
While n>1
  n·m→m: n−1→n
EndWhile
Return m
EndFunc
```

❶ 1 is stored as the initial value for m.

![p0021_v02.png](../assets/program-editor/p0021_v02.png)

Note (CAS): Functions and programs cannot use a local variable to perform symbolic calculations.

### CAS: Performing Symbolic Calculations

If you want a function or program to perform symbolic calculations, you must use a global variable instead of a local. However, you must be certain that the global variable does not already exist outside of the program. The following methods can help.

- Refer to a global variable name, typically with two or more characters, that is not likely to exist outside of the function or program.

- Include DelVar within a program to delete the global variable, if it exists, before referring to it. (DelVar does not delete locked or linked variables.)
