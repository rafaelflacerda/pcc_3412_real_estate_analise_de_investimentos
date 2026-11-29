---
id: "lua-api/10-image-library"
manual: "TI-Nspire Lua Scripting API Reference Guide"
caminho: "Chapter 10 Image Library + 10.1 new + 10.2 copy + 10.3 height + 10.4 rotate + 10.5 width"
paginas: [48, 49]
palavras_chave: ["Chapter 10 Image Library", "10.1 new", "10.2 copy", "10.3 height", "10.4 rotate", "10.5 width", "platform.apiLevel", "image.new", "height()", "width()"]
anterior: "lua-api/9-graphics-library.md"
proximo: "lua-api/11-locale-library.md"
---

<!-- p. 48 -->

# Chapter 10 Image Library

An "image" object is a container for graphical images, typically small GUI objects such as buttons, arrowheads, and other such graphical adornments.

Starting with platform.apiLevel = '2.3' this library has been reworked to image resources rather then images encoded as strings inside the script itself. Please refer to section B.1on page 163 for details about the deprecated behavior.

## 10.1 new

```
img = image.new(string) -- API Level < 2.3
img = image.new(resource) -- API Level 2.3
```

This function returns a new image object from an image resource or string, based on the API level. These two different kinds of image description cannot be mixed within one script. Image resources support alpha blending on all platforms of the TI-Nspire™ product family.

For details about authoring image resources please refer to the Script Editor section in either the teacher or student TI-Nspire™ software guidebook.

Introduced in platform.apiLevel = '1.0'

Extended in platform.apiLevel = '2.3'

## 10.2 copy

```
cimage = image:copy(width, height)
```

Returns a copy of the input image scaled to fit the specified pixel width and height. The width and height default to the size of the input image.

Introduced in platform.apiLevel = '1.0'

## 10.3 height

```
h = image:height()
```

Returns the pixel height of the image.

Introduced in platform.apiLevel = '1.0'

## 10.4 rotate

```
rimage = image:rotate(angle)
```

Returns a copy of the input image rotated counterclockwise by angle degrees.

Introduced in platform.apiLevel = '2.0'

<!-- p. 49 -->

## 10.5 width

w = image:width()

Returns the pixel width of the image.

#### Introduced in platform.apiLevel = '1.0'
