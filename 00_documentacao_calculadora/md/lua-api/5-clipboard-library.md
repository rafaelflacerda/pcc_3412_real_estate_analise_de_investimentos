---
id: "lua-api/5-clipboard-library"
manual: "TI-Nspire Lua Scripting API Reference Guide"
caminho: "Chapter 5 Clipboard Library + 5.1 addText + 5.2 getText"
paginas: [30]
palavras_chave: ["Chapter 5 Clipboard Library", "5.1 addText", "5.2 getText", "clipboard.addText", "platform.apiLevel", "clipboard.getText", "getText()"]
anterior: "lua-api/4-class-library.md"
proximo: "lua-api/6-cursor-library.md"
---

<!-- p. 30 -->

# Chapter 5 Clipboard Library

## 5.1 addText

```
clipboard.addText(string)
```

This routine adds the contents of string to the Clipboard as plain text, MIME type "text/plain".

Introduced in platform.apiLevel = '1.0'

## 5.2 getText

```
clipboard.getText()
```

This routine returns the contents of the Clipboard as a string of plain text. If the Clipboard does not contain any text (MIME type "text/plain"), this routine returns nil.

Introduced in platform.apiLevel = '1.0'
