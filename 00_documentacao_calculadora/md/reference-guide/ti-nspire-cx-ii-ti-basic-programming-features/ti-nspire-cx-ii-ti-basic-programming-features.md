---
id: "reference-guide/ti-nspire-cx-ii-ti-basic-programming-features/ti-nspire-cx-ii-ti-basic-programming-features"
manual: "TI-Nspire CAS Reference Guide"
caminho: "TI-Nspire CX II - TI-Basic Programming Features + Auto-indentation in Programming Editor + Improved Error Messages for TI-Basic"
paginas: [263, 264, 265]
palavras_chave: ["TI-Nspire CX II - TI-Basic Programming Features", "Auto-indentation in Programming Editor", "Improved Error Messages for TI-Basic"]
anterior: "reference-guide/eostm-equation-operating-system-hierarchy/eostm-equation-operating-system-hierarchy.md"
proximo: "reference-guide/constants-and-values/constants-and-values.md"
---

<!-- p. 263 -->

# TI-Nspire CX II - TI-Basic Programming Features

## Auto-indentation in Programming Editor

The TI-Nspire™ program editor now auto-indents statements inside a block command.

Block commands are If/EndIf, For/EndFor, While/EndWhile, Loop/EndLoop, Try/EndTry

The editor will automatically prepend spaces to program commands inside a block command. The closing command of the block will be aligned with the opening command.

The example below shows auto-indentation in nested block commands.

![p0263_i01.png](../../assets/reference-guide/p0263_i01.png)

Code fragments that are copied and pasted will retain the original indentation.

Opening a program created in an earlier version of the software will retain the original indentation.

## Improved Error Messages for TI-Basic

### Errors

| Error Condition | New message |
|---|---|
| Error in condition statement (If/While) | A conditional statement did not resolve to TRUE or FALSE NOTE: With the change to place the cursor on the line with the error, we no longer need to specify if the error is in an "If" statement or a "While" statement. |
| Missing EndIf | Expected EndIf but found a different end statement |
| Missing EndFor | Expected EndFor but found a different end statement |
| Missing EndWhile | Expected EndWhile but found a different end statement |
| Missing EndLoop | Expected EndLoop but found a different end statement |

<!-- p. 264 -->

| Error Condition | New message |
|---|---|
| Missing EndTry | Expected EndTry but found a different end statement |
| "Then" omitted after If <condition> | Missing If..Then |
| "Then" omitted after ElseIf <condition> | Then missing in block: ElseIf. |
| When "Then", "Else" and "ElseIf" were encountered outside of control blocks | Else invalid outside of blocks: If..Then..EndIf or Try..EndTry |
| "ElseIf" appears outside of "If..Then..EndIf" block | ElseIf invalid outside of block: If..Then..EndIf |
| "Then" appears outside of "If....EndIf" block | Then invalid outside of block: If..EndIf |

### Syntax Errors

In case commands that expect one or more arguments are called with an incomplete list of arguments, a "Too few argument error" will be issued instead of "syntax" error

![p0264_i01.png](../../assets/reference-guide/p0264_i01.png)

![p0264_i02.png](../../assets/reference-guide/p0264_i02.png)

![p0264_i03.png](../../assets/reference-guide/p0264_i03.png)

![p0264_i04.png](../../assets/reference-guide/p0264_i04.png)

![p0264_i05.png](../../assets/reference-guide/p0264_i05.png)

![p0264_i06.png](../../assets/reference-guide/p0264_i06.png)

<!-- p. 265 -->

![p0265_i01.png](../../assets/reference-guide/p0265_i01.png)

![p0265_i02.png](../../assets/reference-guide/p0265_i02.png)

Note: When an incomplete list of arguments is not followed by a comma, the error message is: "too few arguments". This is the same as previous releases.

![p0265_i03.png](../../assets/reference-guide/p0265_i03.png)

<!-- p. 264 -->

Current behavior

New CX II behavior

<!-- p. 265 -->

Current behavior

New CX II behavior
