---
id: "lua-api/15-string-library-extension"
manual: "TI-Nspire Lua Scripting API Reference Guide"
caminho: "Chapter 15 String Library Extension + 15.1 split + 15.2 uchar + 15.3 usub"
paginas: [60]
palavras_chave: ["Chapter 15 String Library Extension", "15.1 split", "15.2 uchar", "15.3 usub", "string.split", "platform.apiLevel", "string.uchar", "string.usub", "string.sub", "usub()"]
anterior: "lua-api/14.8-withgc.md"
proximo: "lua-api/15.4-pack.md"
---

<!-- p. 60 -->

# Chapter 15 String Library Extension

In addition to the standard Lua string functions, a few routines aid handling Unicode strings.

## 15.1 split

```
string.split(str [,delim])
```

Divides str into substrings based on a delimiter, returning a list of the substrings. The default pattern for the delimiter is white space ("%s+").

Introduced in platform.apiLevel = '1.0'

## 15.2 uchar

```
string.uchar(chnum, ...)
```

Unicode characters can be included in strings by encoding them in UTF-8. This routine converts one or more Unicode character numbers into a UTF-8 string.

Introduced in platform.apiLevel = '1.0'

## 15.3 usub

```
string.usub(str, startpos, endpos)
or
str:usub(startpos, endpos)
```

This routine returns a substring of str. It is the Unicode version of string.sub. It accounts for multi-byte characters encoded in UTF-8.

#### Caution

This is an expensive routine. It allocates a temporary memory buffer during its operation.

#### Listing 15.1: Examples for string.usub()

```
print(string.usub("abc", 1, 1)) -- prints "a"
print(string.usub("abc", 2, 2)) -- prints "b"
print(string.usub("abc", 2, 3)) -- prints "bc"
```

Introduced in platform.apiLevel = '1.0'
