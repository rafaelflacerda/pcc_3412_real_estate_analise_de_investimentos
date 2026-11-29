---
id: "lua-api/19-physics-library"
manual: "TI-Nspire Lua Scripting API Reference Guide"
caminho: "Chapter 19 Physics Library + 19.1 Miscellaneous routines"
paginas: [67, 68]
palavras_chave: ["Chapter 19 Physics Library", "19.1 Miscellaneous routines", "physics.net", "platform.apiLevel", "physics.misc.INFINITY", "physics.misc.momentForBox", "physics.Body", "physics.misc.momentForCircle", "physics.Vect", "physics.misc.momentForPoly", "physics.misc.momentForSegment", "INFINITY()"]
anterior: "lua-api/18-variable-library.md"
proximo: "lua-api/19.2-vectors.md"
---

<!-- p. 67 -->

# Chapter 19 Physics Library

This is an interface library to Chipmunk Physics version 5.3.4. For details about this library see http://chipmunk-physics.net/release/Chipmunk-5.x/Chipmunk-5.3.4-Docs/.

To use this library the physics module must be loaded: "require ('physics')".

This library is introduced in platform.apiLevel = '2.0'.

## 19.1 Miscellaneous routines

### 19.1.1 INFINITY

```
infinity = physics.misc.INFINITY()
```

| Parameter | Type | Description |
|---|---|---|
| Infinity | out number | Infinity value |

Returns a number representing infinity in the physics engine.

Introduced in platform.apiLevel = '2.0'

### 19.1.2 momentForBox

inertia = physics.misc.momentForBox(mass, width, height)

| Parameter | Type | Description |
|---|---|---|
| mass | in number | The mass of the box |
| width | in number | The width of the box |
| height | in number | The height of the box |
| inertia | out number | The inertia of the box |

This routine computes the moment of inertia for a solid box. This is a useful helper routine for computing the moment of inertia as an input to the physics.Body(...) constructor.

Introduced in platform.apiLevel = '2.0'

### 19.1.3 momentForCircle

inertia = physics.misc.momentForCircle(mass, innerRadius, outerRadius, offBody)

| Parameter | Type | Description |
|---|---|---|
| mass | in number | The mass of the circle |
| innerRadius | in number | The inner radius of the circle |

<!-- p. 68 -->

| Parameter | Type | Description |
|---|---|---|
| outerRadius | in number | The outer radius of the circle |
| offset | in physics.Vect | The offset of the circle from the center of gravity |
| inertia | out number | The inertia of the circle |

This routine computes the moment of inertia for a circle. A solid circle has an inner radius of 0. This is a useful helper routine for computing the moment of inertia as an input to the physics.Body(...) constructor.

Introduced in platform.apiLevel = '2.0'

### 19.1.4 momentForPoly

inertia = physics.misc.momentForPoly(mass, vertices, offset)

| Parameter | Type | Description |
|---|---|---|
| mass | in number | The mass of the polygon |
| vertices | in {physics.Vect} | A list of vertices defining the shape of the polygon |
| offset | in physics.Vect | The offset of the polygon from the center of gravity |
| inertia | out number | The inertia of the polygon |

This routine computes the moment of inertia for a polygon. This is a useful helper routine for computing the moment of inertia as an input to the physics.Body(...) constructor.

Introduced in platform.apiLevel = '2.0'

### 19.1.5 momentForSegment

inertia = physics.misc.momentForSegment(mass, endPointA,

```
endPointB)
```

| Parameter | Type | Description |
|---|---|---|
| mass | in number | The mass of the segment |
| endPointA | in physics.Vect | The point defining one end of the segment |
| endPointB | in physics.Vect | The point defining the other end of the segment |
| inertia | out number | The inertia of the segment |

This routine computes the moment of inertia for a segment. The end points can be in either world or local coordinates. This is a useful helper routine for computing the moment of inertia as an input to the physics.Body (...) constructor.

Introduced in platform.apiLevel = '2.0'
