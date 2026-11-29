---
id: "program-editor/using-if-lbl-and-goto-to-control-program-flow"
manual: "TI-Nspire Program Editor Guidebook"
caminho: "Getting Started with the Program Editor > Using If, Lbl, and Goto to Control Program Flow"
paginas: [23, 24, 25, 26]
palavras_chave: ["Using If, Lbl, and Goto to Control Program Flow", "number was > 5"]
anterior: "program-editor/calling-one-program-from-another.md"
proximo: "program-editor/using-loops-to-repeat-a-group-of-commands.md"
---

<!-- p. 23 -->

# Using If, Lbl, and Goto to Control Program Flow

The If command and several If...EndIf structures let you execute a statement or block of statements conditionally, that is, based on the result of a test (such as x>5). Lbl (label) and Goto commands let you branch, or jump, from one place to another in a function or program.

The If command and several If...EndIf structures reside on the Program Editor's Control menu.

<!-- p. 24 -->

When you insert a structure such as If...Then...EndIf, a template is inserted at the cursor location. The cursor is positioned so that you can enter a conditional test.

### If Command

To execute a single command when a conditional test is true, use the general form:

![p0024_i01.png](../assets/program-editor/p0024_i01.png)

**Exemplo (transcrito):**

```
If x>5
  Disp "x is greater than 5 "
Disp x
```

- ❶ Executed only if x>5; otherwise, skipped.

![p0024_v03.png](../assets/program-editor/p0024_v03.png)

- ❷ Always displays the value of x.

![p0024_v04.png](../assets/program-editor/p0024_v04.png)

In this example, youmust store a value to x before executing the If command.

### If...Then...EndIf Structures

To execute one group of commands if a conditional test is true, use the structure:

![p0024_i02.png](../assets/program-editor/p0024_i02.png)

**Exemplo (transcrito):**

```
If x>5 Then
  Disp "x is greater than 5 "
  2·x→x
EndIf
Disp x
```

- ❶ Executed only if x>5.

![p0024_v05.png](../assets/program-editor/p0024_v05.png)

Displays the value of:

- ❷ 2x if x>5

![p0024_v06.png](../assets/program-editor/p0024_v06.png)

x if x≤5

Note: EndIf marks the end of the Then block that is executed if the condition is true.

### If...Then...Else...EndIf Structures

To execute one group of commands if a conditional test is true and a different group if the condition is false, use this structure:

<!-- p. 25 -->

![p0025_i01.png](../assets/program-editor/p0025_i01.png)

**Exemplo (transcrito):**

```
If x>5 Then
  Disp "x is greater than 5 "
  2·x→x
Else
  Disp "x is less than or equal to 5 "
  5·x→x
EndIf
Disp x
```

- ❶ Executed only if x>5.

- ❷ Executed only if x≤5.

❸

Displays value of:

2x if x>5 5x if x≤5

### If...Then...ElseIf... EndIf Structures

A more complex form of the If command lets you test for multiple conditions. Suppose you want a program to test a user-supplied argument that signifies one of four options.

To test for each option (If Choice=1, If Choice=2, and so on), use the If...Then...ElseIf...EndIf structure.

### Lbl and Goto Commands

You can also control the flow by using Lbl (label) and Goto commands. These commands reside on the Program Editor's Transfers menu.

Use the Lbl command to label (assign a name to) a particular location in the function or program.

Lbl labelName

name to assign to this location (use the same naming convention as a variable name)

You can then use the Goto command at any point in the function or program to branch to the location that corresponds to the specified label.

Goto labelName

specifies which Lbl command to branch to

Because a Goto command is unconditional (it always branches to the specified label), it is often used with an If command so that you can specify a conditional test. For example:

<!-- p. 26 -->

![p0026_i01.png](../assets/program-editor/p0026_i01.png)

**Exemplo (transcrito):**

```
If x>5
  Goto GT5
Disp x

-----------

Lbl GT5
Disp "The number was > 5"
```

- ❶ If x>5, branches directly to label GT5.

- ❷ For this example, the program must include commands (such as Stop) that prevent Lbl GT5 from being executed if x≤5.
