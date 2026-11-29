---
id: "program-editor/defining-a-program-or-function"
manual: "TI-Nspire Program Editor Guidebook"
caminho: "Getting Started with the Program Editor > Defining a Program or Function + Viewing a Program or Function + Opening a Function or Program for Editing + Importing a Program from a Library + Creating a Copy of a Function or Program + Renaming a Program or Function + Changing the Library Access Level + Finding Text + Finding and Replacing Text + Closing the Current Function or Program"
paginas: [5, 6, 7, 8, 9, 10, 11]
palavras_chave: ["Defining a Program or Function", "Viewing a Program or Function", "Opening a Function or Program for Editing", "Importing a Program from a Library", "Creating a Copy of a Function or Program", "Renaming a Program or Function", "Changing the Library Access Level", "Finding Text", "Finding and Replacing Text", "Closing the Current Function or Program", "Program Editor > New", "Insert > Program Editor > New"]
anterior: "program-editor/getting-started-with-the-program-editor.md"
proximo: "program-editor/running-programs-and-evaluating-functions.md"
---

<!-- p. 5 -->

# Defining a Program or Function

### Starting a new Program Editor

1. Make sure you are in the document and problem in which you want to create the program or function.

![p0005_i01.png](../assets/program-editor/p0005_i01.png)

2. Click Insert button on the application toolbar, and select Program Editor > New. (On the handheld, press [doc] and select Insert > Program Editor > New.)

![p0005_i02.png](../assets/program-editor/p0005_i02.png)

3. Type a name for the function or program you are defining.

4. Select the Type (Program or Function).

5. Set the Library Access:

- To use the function or program only from the current document and problem, select None.

- To make the function or program accessible from any document but not visible in the Catalog, select LibPriv.

- To make the function or program accessible from any document and also visible in the Catalog, select LibPub (Show in Catalog). For more information, see Libraries.

6. Click OK.

A new instance of the Program Editor opens, with a template matching the selections you made.

![p0005_i03.png](../assets/program-editor/p0005_i03.png)

**Exemplo (transcrito):**

```
Define prgm1()=
Prgm
⬚
EndPrgm
```

<!-- p. 6 -->

### Entering Lines into a Function or Program

The Program Editor does not execute the commands or evaluate expressions as you type them. They are executed only when you evaluate the function or run the program.

1. If your function or program will require the user to supply arguments, type parameter names in the parentheses that follow the name. Separate parameters with a comma.

![p0006_i01.png](../assets/program-editor/p0006_i01.png)

**Exemplo (transcrito):**

```
Define prgm1(a,b)=
Prgm
⬚
EndPrgm
```

2. Between the Func and EndFunc (or Prgm and EndPrgm) lines, type the lines of statements that make up your function or program.

![p0006_i02.png](../assets/program-editor/p0006_i02.png)

**Exemplo (transcrito):**

```
Define prgm1(a,b)=
Prgm
Disp "a=",a
Disp "b=",b
Disp "a^b=",a^b
EndPrgm
```

- You can either type the names of functions and commands or insert them from the Catalog.

- A line can be longer than the width of the screen; if so, you might have to scroll to view the entire statement.

- After typing each line, press Enter. This inserts a new blank line and lets you continue entering another line.

- Use the ◄, ►, ▲, and ▼ arrow keys to scroll through the function or program for entering or editing commands.

### Inserting Comments

Comments can be useful to someone viewing or editing the program. They are not displayed when the program runs and have no effect on program flow. The © symbol displays at the beginning of the line with the comment.

<!-- p. 7 -->

![p0007_i01.png](../assets/program-editor/p0007_i01.png)

**Exemplo (transcrito):**

```
Define LibPub volcyl(ht,r)=
Prgm
©volcyl(ht,r) => volume of cylinder
Disp "Volume=",approx(π·r^2·ht)
©This is another comment.
EndPrgm
```

- ❶ Comment showing required syntax. Because this library object is public and this comment is the first line in a Func or Prgm block, the comment is displayed in the Catalog as help. For more information, see Libraries.

### To insert a comment:

1. Position the cursor at the end of the line in which you want to insert a comment.

2. From the Actions menu, click Insert Comment, or press Ctrl+T.

3. Type the text of the comment after the © symbol.

### Checking Syntax

The Program Editor lets you check the function or program for correct syntax.

- From the Check Syntax & Store menu, click Check Syntax.

If the syntax checker finds any syntax errors, it displays an error message and tries to position the cursor near the first error so you can correct it.

![p0007_i02.png](../assets/program-editor/p0007_i02.png)

**Exemplo (transcrito):**

```
Define prgm[ilegível]
Prgm
Disp "a=",a [ilegível]
Disp "b=",b [ilegível]
Disp "a^b=";a^b
EndPrgm
(janela "Error" sobreposta com a mensagem "Syntax")
```

### Storing the Function or Program

You must store your function or program to make it accessible. The Program Editor automatically checks the syntax before storing.

<!-- p. 8 -->

An asterisk (*) is displayed in the upper left corner of the Program Editor to indicate that the function or program has not been stored.

- From the Check Syntax & Store menu, click Check Syntax & Store.

If the syntax checker finds any syntax errors, it displays an error message and tries to position the cursor near the first error.

If no syntax errors are found, the message "Stored successfully" is displayed in the status line at the top of the Program Editor.

Note: If the function or program is defined as a library object, you must also save the document in the designated library folder and refresh libraries to make the object accessible to other documents. For more information, see Libraries.

## Viewing a Program or Function

1. From the Actions menu, click View.

![p0008_i01.png](../assets/program-editor/p0008_i01.png)

2. If the function or program is a library object, select its library from the Location list.

3. Select the function or program name from the Name list.

The function or program is displayed in a viewer.

![p0008_i02.png](../assets/program-editor/p0008_i02.png)

**Exemplo (transcrito):**

```
Define func1(n)=
Func
    Return n^3+16
EndFunc
```

4. Use the arrow keys to view the function or program.

5. If you want to edit the program, click Edit.

Handheld: Press [tab] to highlight Edit, and then press [enter].

<!-- p. 9 -->

Note: The Edit selection is available only for functions and programs defined in the current problem. To edit a library object, you must first open its library document.

## Opening a Function or Program for Editing

You can open a function or program from the current problem only.

Note: You cannot modify a locked program or function. To unlock the object, go to a Calculator page and use the unLock command.

1. Display the list of available functions and programs.

- From the Actions menu, click Open.

![p0009_i01.png](../assets/program-editor/p0009_i01.png)

2. Click the item to open.

## Importing a Program from a Library

You can import a function or program defined as a library object into a Program Editor within the current problem. The imported copy is not locked, even if the original is locked.

1. From the Actions menu, click Import.

![p0009_i02.png](../assets/program-editor/p0009_i02.png)

2. Select the Library Name.

3. Select the Name of the object.

4. If you want the imported object to have a different name, type the name under Import As.

## Creating a Copy of a Function or Program

When creating a new function or program, you might find it easier to start with a copy of the current one. The copy that you create is not locked, even if the original is locked.

1. From the Actions menu, click Create Copy.

<!-- p. 10 -->

2. Type a new name, or click OK to accept the proposed name.

3. If you want to change the access level, select Library Access, and select a new level.

## Renaming a Program or Function

You can rename and (optionally) change the access level of the current function or program.

1. From the Actions menu, click Rename.

![p0010_i01.png](../assets/program-editor/p0010_i01.png)

2. Type a new name, or click OK to accept the proposed name.

3. If you want to change the access level, select Library Access, and select a new level.

## Changing the Library Access Level

1. From the Actions menu, click Change Library Access.

![p0010_i02.png](../assets/program-editor/p0010_i02.png)

2. Select the Library Access:

- To use the function or program only from the current Calculator problem, select None.

- To make function or program accessible from any document but not visible in the Catalog, select LibPriv.

- To make the function or program accessible from any document and also visible in the Catalog, select LibPub.

## Finding Text

1. From the Actions menu, click Find.

![p0010_i03.png](../assets/program-editor/p0010_i03.png)

<!-- p. 11 -->

2. Type the text that you want to find, and click OK.

- If the text is found, it is highlighted in the program.

- If the text is not found, a notification message is displayed.

## Finding and Replacing Text

1. From the Actions menu, click Find and Replace.

![p0011_i01.png](../assets/program-editor/p0011_i01.png)

2. Type the text that you want to find.

3. Type the replacement text.

4. Click Replace to replace the first occurrence after the cursor position.

-or-

Click Replace All to replace every occurrence.

Note: If the text is found in a math template, a message is displayed to warn you that your replacement text will replace the whole template-not just the found text.

## Closing the Current Function or Program

- From the Actions menu, click Close.

If the function or program has unstored changes, you are prompted to check syntax and store before closing.
