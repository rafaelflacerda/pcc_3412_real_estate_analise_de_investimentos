---
id: "program-editor/using-loops-to-repeat-a-group-of-commands"
manual: "TI-Nspire Program Editor Guidebook"
caminho: "Getting Started with the Program Editor > Using Loops to Repeat a Group of Commands + Changing Mode Settings"
paginas: [26, 27, 28, 29, 30]
palavras_chave: ["Using Loops to Repeat a Group of Commands", "Changing Mode Settings", "setMode()"]
anterior: "program-editor/using-if-lbl-and-goto-to-control-program-flow.md"
proximo: "program-editor/debugging-programs-and-handling-errors.md"
---

<!-- p. 26 -->

# Using Loops to Repeat a Group of Commands

To repeat the same group of commands successively, use one of the loop structures. Several types of loops are available. Each type gives you a different way to exit the loop, based on a conditional test.

Loop and loop-related commands reside on the Program Editor's Control and Transfers menus.

When you insert one of the loop structures, its template is inserted at the cursor location. You can then begin entering the commands that will be executed within the loop.

### For...EndFor Loops

A For...EndFor loop uses a counter to control the number of times the loop is repeated. The syntax of the For command is:

For variable, begin, end [, increment ]

❶

❷

❸

❹

- ❶ Name of a variable to be used as a counter

- ❷ Value assigned to variable when the For loop begins.

- ❸ Value compared to the current value of variable at each iteration of the loop. The loop exits when variable exceeds end.

- ❹ Value added to variable at each iteration of the loop (This argument is optional. The default increment is 1.)

At each iteration of the For loop, the variable value is compared to the end value. If variable does not exceed end, the commands within the For...EndFor loop are executed and the loop repeats; otherwise, control jumps to the command following EndFor.

<!-- p. 27 -->

![p0027_i01.png](../assets/program-editor/p0027_i01.png)

**Exemplo (transcrito):**

```
For i,0,5,1
--------
--------
EndFor
(diagrama: seta "i ≤ 5" de EndFor de volta para For i,0,5,1; seta "i > 5" de For i,0,5,1 para depois de EndFor)
```

Note: The For command automatically increments the counter variable so that the function or program can exit the loop after a certain number of repetitions.

At the end of the loop (EndFor), control loops back to the For command, where the counter variable is incremented and compared to end.

### For example:

![p0027_i02.png](../assets/program-editor/p0027_i02.png)

**Exemplo (transcrito):**

```
For i,0,5,1
  Disp i
EndFor
Disp i
```

❶ Displays 0, 1, 2, 3, 4, and 5.

![p0027_v04.png](../assets/program-editor/p0027_v04.png)

❷ Displays 6. When variable increments to 6, the loop is not executed.

![p0027_v05.png](../assets/program-editor/p0027_v05.png)

### Notes:

- You can declare variable as local if it does not need to be saved after the function or program stops.

- You can set end to a value less than begin, provided you also set increment to a negative value.

### While...EndWhile Loops

A While...EndWhile loop repeats a block of commands as long as a specified condition is true. The syntax of the While command is:

While condition

When While is executed, condition is evaluated. If condition is true, the loop is executed; otherwise, control jumps to the command following EndWhile.

![p0027_i03.png](../assets/program-editor/p0027_i03.png)

**Exemplo (transcrito):**

```
While x<5
--------
--------
EndWhile
(diagrama: seta "x < 5" de While x<5 para a primeira linha do corpo; seta "x ≥ 5" de While x<5 para depois de EndWhile; seta de EndWhile de volta para While x<5)
```

Note: The While command does not automatically change the condition. You must include commands that allow the function or program to exit the loop.

<!-- p. 28 -->

At the end of the loop (EndWhile), control jumps back to the While command, where condition is re-evaluated.

To execute the loop the first time, the condition must initially be true.

- Any variables referenced in the condition must be set before the While command. (You can build the values into the function or program, or you can prompt the user to enter the values.)

- The loop must contain commands that change the values in the condition, eventually causing it to be false. Otherwise, the condition is always true and the function or program cannot exit the loop (called an infinite loop).

### For example:

![p0028_i01.png](../assets/program-editor/p0028_i01.png)

**Exemplo (transcrito):**

```
0→x
While x<5
  Disp x
  x+1→x
EndWhile
Disp x
```

- ❶ Initially sets x.

- ❷ Displays 0, 1, 2, 3, and 4.

- ❸ Increments x.

- ❹ Displays 5. When x increments to 5, the loop is not executed.

### Loop...EndLoop Loops

A Loop...EndLoop creates an infinite loop, which is repeated endlessly. The Loop command does not have any arguments.

![p0028_i02.png](../assets/program-editor/p0028_i02.png)

**Exemplo (transcrito):**

```
Loop
--------
--------
EndLoop
--------
(diagrama: seta de EndLoop de volta para Loop)
```

Typically, you insert commands in the loop that let the program exit from the loop. Commonly used commands are: If, Exit, Goto, and Lbl (label). For example:

<!-- p. 29 -->

![p0029_i01.png](../assets/program-editor/p0029_i01.png)

**Exemplo (transcrito):**

```
0→x
Loop
  Disp x
  x+1→x
  If x>5
    Exit
EndLoop
Disp x
```

- ❶ An If command checks the condition.

- ❷ Exits the loop and jumps to here when x increments to 6.

Note: The Exit command exits from the current loop.

In this example, the If command can be anywhere in the loop.

| When the If command is: | The loop is: |
|---|---|
| At the beginning of the loop | Executed only if the condition is true. |
| At the end of the loop | Executed at least once and repeated only if the condition is true. |

The If command could also use a Goto command to transfer program control to a specified Lbl (label) command.

### Repeating a Loop Immediately

The Cycle command immediately transfers program control to the next iteration of a loop (before the current iteration is complete). This command works with For...EndFor, While...EndWhile, and Loop...EndLoop.

### Lbl and Goto Loops

Although the Lbl (label) and Goto commands are not strictly loop commands, they can be used to create an infinite loop. For example:

![p0029_i02.png](../assets/program-editor/p0029_i02.png)

**Exemplo (transcrito):**

```
Lbl START
--------
--------
Goto START
--------
(diagrama: seta de Goto START de volta para Lbl START)
```

As with Loop...EndLoop, the loop should contain commands that let the function or program exit from the loop.

<!-- p. 30 -->

## Changing Mode Settings

Functions and programs can use the setMode() function to temporarily set specific calculation or result modes. The Program Editor's Mode menu makes it easy to enter the correct syntax without requiring you to memorize numeric codes.

Note: Mode changes made within a function or program definition do not persist outside the function or program.

### Setting a Mode

1. Position the cursor where you want to insert the setMode function.

2. From the Mode menu, click the mode to change, and click the new setting.

The correct syntax is inserted at the cursor location. For example:

setMode(1,3)
