---
id: "lua-api/3-2d-editor-library"
manual: "TI-Nspire Lua Scripting API Reference Guide"
caminho: "Chapter 3 2D Editor Library + 3.1 newRichText + 3.2 createChemBox + 3.3 createMathBox + 3.4 getExpression"
paginas: [22, 23]
palavras_chave: ["Chapter 3 2D Editor Library", "3.1 newRichText", "3.2 createChemBox", "3.3 createMathBox", "3.4 getExpression", "D2Editor.newRichText", "platform.apiLevel", "newRichText()", "createMathBox()", "createChemBox()", "getExpression()"]
anterior: "lua-api/2.2-library-functions.md"
proximo: "lua-api/3.5-getexpressionselection.md"
---

<!-- p. 22 -->

# Chapter 3 2D Editor Library

The Lua 2D editor bindings enable 2D rich text editors to be created and manipulated within the

TI-Nspire™ product. 2D rich text editors are created using newRichText().

Script authors should be aware that rich text editors may embed annotations in proprietary markup language. Such markup could be embedded from the script by calling createMathBox() or createChemBox().

Users of the script application may also be able to copy and paste text with other markup information from other TI-Nspire™ applications like Notes. Some information about the markup language used inside the 2D editor is shown in Table 3.1 .

Table 3.1: 2D editor markup language

| Description | Markup | Comment |
|---|---|---|
| Math Box | "\0el {...}" | Contains a 2D formula. |
| Evaluated Math Box expressions | "\0el {...} >' \0el {...}" | A pair of Math Boxes - formula and eval- uated result. |
| Chem Box | "\0chem {...}" | Describes a chemical formula. |
| Other | "\1 ...\" | It is not recommended to utilize this type in scripts as the used markup may change in future releases. But it is recommended that scripts will gracefully handle this type of markup without Lua error. |

## 3.1 newRichText

```
D2Editor.newRichText()
```

Creates and returns a new 2D rich text editor. Default values are illustrated in Listing 3.4 .

#### Note

The program must resize the 2D editor before the text editor widget is painted the first time.

```
editor:move(0, 0)
:setBorder(0)
:setBorderColor(0x000000)
:setColorable(false)
:setDisable2DinRT(false)
:setFontSize(<default system size>)
:setMainFont(<default system font>)
:setReadOnly(false)
:setSelectable(true)
:setTextColor(0x000000)
:setVisible(true)
```

Listing 3.1: Default Values of a new 2D Rich Text Editor

Introduced in platform.apiLevel = '1.0'

## 3.2 createChemBox

```
D2Editor:createChemBox()
```

<!-- p. 23 -->

Inserts a Chem Box in the current cursor position of the editor. Returns the text editor object.

Introduced in platform.apiLevel = '2.0'

## 3.3 createMathBox

```
D2Editor:createMathBox()
```

Inserts a Math Box (Expression Box) in the current cursor position of the editor. Returns the text editor object.

Introduced in platform.apiLevel = '2.0'

## 3.4 getExpression

```
D2Editor:getExpression()
```

Returns the contents of the text editor as a UTF-8 encoded string.

Introduced in platform.apiLevel = '2.0'
