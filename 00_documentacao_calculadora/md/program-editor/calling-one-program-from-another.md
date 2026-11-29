---
id: "program-editor/calling-one-program-from-another"
manual: "TI-Nspire Program Editor Guidebook"
caminho: "Getting Started with the Program Editor > Calling One Program from Another + Controlling the Flow of a Function or Program"
paginas: [22, 23]
palavras_chave: ["Calling One Program from Another", "Controlling the Flow of a Function or Program", "subtest1()"]
anterior: "program-editor/differences-between-functions-and-programs.md"
proximo: "program-editor/using-if-lbl-and-goto-to-control-program-flow.md"
---

<!-- p. 22 -->

# Calling One Program from Another

One program can call another program as a subroutine. The subroutine can be external (a separate program) or internal (included in the main program). Subroutines are useful when a program needs to repeat the same group of commands at several different places.

### Calling a Separate Program

To call a separate program, use the same syntax that you use to run the program from the entry line.

![p0022_i01.png](../assets/program-editor/p0022_i01.png)

**Exemplo (transcrito):**

```
Define subtest1()=
Prgm
 For i,1,4,1
  subtest2(i,i*1000)
EndFor
EndPrgm

Define subtest2(x,y)=
Prgm
 Disp x,y
EndPrgm
(diagrama: seta de subtest2(i,i*1000) para Define subtest2(x,y)=, e seta de EndPrgm de subtest2 de volta para EndFor)
```

### Defining and Calling an Internal Subroutine

To define an internal subroutine, use the Define command with Prgm...EndPrgm. Because a subroutine must be defined before it can be called, it is a good practice to define subroutines at the beginning of the main program.

An internal subroutine is called and executed in the same way as a separate program.

![p0022_i02.png](../assets/program-editor/p0022_i02.png)

**Exemplo (transcrito):**

```
Define subtest1()=
Prgm
  Local subtest2
  Define subtest2(x,y)
  Prgm
    Disp x,y
  EndPrgm
© Beginning of main program
For i,1,4,1
  subtest2(i,i·1000)
EndFor
EndPrgm
```

- ❶ Declares the subroutine as a local variable.

- ❷ Defines the subroutine.

- ❸ Calls the subroutine.

<!-- p. 23 -->

Note: Use the Program Editor's Var menu to enter the Define and Prgm...EndPrgm commands.

### Notes about Using Subroutines

At the end of a subroutine, execution returns to the calling program. To exit a subroutine at any other time, use Return with no argument.

A subroutine cannot access local variables declared in the calling program. Likewise, the calling program cannot access local variables declared in a subroutine.

Lbl commands are local to the programs in which they are located. Therefore, a Goto command in the calling program cannot branch to a label in a subroutine or vice versa.

### Avoiding Circular-Definition Errors

When evaluating a user-defined function or running a program, you can specify an argument that includes the same variable that was used to define the function or create the program. However, to avoid circular-definition errors, you must assign a value for variables that are used in evaluating the function or running the program. For example:

![p0023_i01.png](../assets/program-editor/p0023_i01.png)

**Exemplo (transcrito):**

```
x+1→x
```

- or -

![p0023_i02.png](../assets/program-editor/p0023_i02.png)

**Exemplo (transcrito):**

```
For i,1,10,1
  Disp i
EndFor
```

- ❶ Causes a Circular definition error message if x or i does not have a value. The error does not occur if x or i has already been assigned a value.

![p0023_v03.png](../assets/program-editor/p0023_v03.png)

## Controlling the Flow of a Function or Program

When you run a program or evaluate a function, the program lines are executed in sequential order. However, some commands alter the program flow. For example:

- Control structures such as If...EndIf commands use a conditional test to decide which part of a program to execute.

- Loop commands such as For...EndFor repeat a group of commands.
