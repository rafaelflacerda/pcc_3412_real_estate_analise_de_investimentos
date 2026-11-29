---
id: "python/python-shell"
manual: "TI-Nspire Python Programming Guidebook"
caminho: "Python Workspaces > Python Shell"
paginas: [10, 11, 12]
palavras_chave: ["Python Shell", "Pythagoras.py", "Samples.py", "Add Python > Shell", "Run > Run", "Variables > Vars", "Tools > Reinitialize Shell", "Tools > Clear History", "Edit > Go", "[menu]", "[var]", "[ctrl]"]
anterior: "python/python-workspaces.md"
proximo: "python/python-menu-map.md"
---

<!-- p. 10 -->

# Python Shell

The Python Shell is the interpreter that executes your Python programs, other pieces of Python code, or simple commands.

### Python code

Simple commands

![p0010_i01.png](../assets/python/p0010_i01.png)

**Exemplo (transcrito):**

```
>>>for i in range(5):
...   print(i**i)
...   
...   
1
1
4
27
256
>>>
```

![p0010_i02.png](../assets/python/p0010_i02.png)

**Exemplo (transcrito):**

```
>>>2+3
5
>>>2*3
6
>>>2/3
0.6666666666666666
>>>x=2
>>>y=3
>>>z=x**2+y**2
>>>z
13
[cortado na imagem: a tela indica 11/12; uma linha não aparece]
```

### Adding a Python Shell page

To add a new Python Shell page in the current problem, press [menu] and select Add Python > Shell.

![p0010_i03.png](../assets/python/p0010_i03.png)

The Python Shell can also be launched from the Python Editor by executing a program by pressing [menu] and selecting Run > Run.

![p0010_i04.png](../assets/python/p0010_i04.png)

**Exemplo (transcrito):**

```
>>>#Running Pythagoras.py
>>>from Pythagoras import *
>>>
```

### Working in the Python Shell

Pressing [menu] displays the Document Tools menu. With these menu options you can add, move, and copy blocks of code.

Document Tools menu

![p0010_i05.png](../assets/python/p0010_i05.png)

![p0010_i06.png](../assets/python/p0010_i06.png)

<!-- p. 11 -->

Note: If you use any method from one of the available modules, be sure to execute an import module statement first as in any Python coding environment.

Interaction with the Shell output is similar to the Calculator app where you can select and copy previous inputs and outputs for use elsewhere in the Shell, Editor, or other apps.

Up arrow to select, then copy and paste to the desired location

![p0011_i01.png](../assets/python/p0011_i01.png)

**Exemplo (transcrito):**

```
>>>from math import *
>>>sin(pi/2)
1.0
>>>
```

Global functions and variables from the last run program can be inserted by pressing [var] or [ctrl]+[L] and selecting from the list or press [menu] and select Variables > Vars: Last Run Program.

To choose from a list of global functions and variables from both the last run program and any imported modules, press [menu] and select Variables > Vars: All.

Variables menu

![p0011_i02.png](../assets/python/p0011_i02.png)

Last Run Program variables All variables

![p0011_i03.png](../assets/python/p0011_i03.png)

**Exemplo (transcrito):**

```
>>>#Running Samples.py
>>>from Samples import *
>>>
[lista na tela, aberta com var: f1, f2, x, y, z]
```

![p0011_i04.png](../assets/python/p0011_i04.png)

**Exemplo (transcrito):**

```
>>>#Running Samples.[cortado na imagem]
>>>from Samples impo[cortado na imagem]
>>>
[lista na tela: acos, acosh, asin, asinh, atan, atan2, atanh, ceil, copysign, cos, cosh, degrees; a lista continua cortada]
```

All Python Shell pages in the same problem share the same state (user-defined and imported variable definitions). When you save or run a Python program in that problem, or press[menu]and select Tools > Reinitialize Shell, the Shell history will then have a gray background indicating that the previous state is no longer valid.

<!-- p. 12 -->

Before saving or reinitializing After saving or reinitializing

![p0012_i01.png](../assets/python/p0012_i01.png)

**Exemplo (transcrito):**

```
>>>#Running Samples.py
>>>from Samples import *
>>>y
4.5
>>>
```

![p0012_i02.png](../assets/python/p0012_i02.png)

**Exemplo (transcrito):**

```
>>>#Running Samples.py
>>>from Samples import *
>>>y
4.5
>>>y
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
NameError: name 'y' isn't defined
>>>
```

Note: The[menu]Tools > Clear History option clears the screen of any previous activity in the Shell, but variables are still available.

### Messages

Error and other informational messages may display while you are in a Python session. If an error is displayed in the Shell when a program executes, a program line number will display. Press [ctrl] [menu] and select Go to Python Editor. In the Editor, press [menu] then select Edit > Go to Line. Enter the line number and press [enter]. The cursor will display on the first character of the line where the error occurred.

### Interrupting a Running Program

While a program or function is running, the busy pointer [ícone: ponteiro ocupado] is displayed.

- To stop the program or function,

- Windows®: Press the F12 key.

- Mac®: Press the F5 key.

- Handheld: Press the [home/on] key.
