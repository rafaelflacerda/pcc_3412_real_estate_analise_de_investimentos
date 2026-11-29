---
id: "lua-api/00-capa-e-sumario"
manual: "TI-Nspire Lua Scripting API Reference Guide"
caminho: "Capa, informações e sumário"
paginas: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16]
palavras_chave: ["Capa, informações e sumário", "www.lua.org", "license.html", "physics.net", "math.eval", "math.evalStr", "math.setEvalSettings", "string.usub", "string.pack", "string.unpack", "physics.Body", "physics.Space"]
anterior: null
proximo: "lua-api/1-standard-libraries.md"
---

# Capa, informações e sumário

<!-- p. 1 -->

![p0001_i01.png](../assets/lua-api/p0001_i01.png)

![p0001_i02.png](../assets/lua-api/p0001_i02.png)

#### Lua Scripting API Reference Guide

Learn more about TI Technology through the online help at education.ti.com/eguide.

<!-- p. 2 -->

#### Important Information

Except as otherwise expressly stated in the License that accompanies a program, Texas Instruments makes no warranty, either express or implied, including but not limited to any implied warranties of merchantability and fitness for a particular purpose, regarding any programs or book materials and makes such materials available solely on an "as-is" basis. In no event shall Texas Instruments be liable to anyone for special, collateral, incidental, or consequential damages in connection with or arising out of the purchase or use of these materials, and the sole and exclusive liability of Texas Instruments, regardless of the form of action, shall not exceed the amount set forth in the license for the program. Moreover, Texas Instruments shall not be liable for any claim of any kind whatsoever against the use of these materials by any other party.

#### © 2023 Texas Instruments Incorporated

The TI-Nspire™ software uses Lua as scripting environment. For copyright and license information, see http://www.lua.org/license.html.

The TI-Nspire™ software uses Chipmunk Physics version 5.3.4 as simulation environment. For license information, see http://chipmunk-physics.net/release/Chipmunk-5.x/Chipmunk-5.3.4-Docs/.

Microsoft® and Windows® are registered trademarks of Microsoft Corporation in the United States and/or other countries.

Mac OS®, iPad® and OS X® are registered trademarks of Apple Inc.

Unicode® is a registered trademark of Unicode, Inc. in the United States and other countries.

Bluetooth® word mark and logos are registered trademark owned by Bluetooth SIG, Inc.

Actual products may vary slightly from provided images.

<!-- p. 3 -->

#### Contents

Chapter 1 Standard Libraries

1

1.1 Basic Library Functions

1

1.1.1 Coroutine Sub-Library

1

1.2 Module Library

1

1.3 String Library

1

1.4 Table Library

2

1.5 Math Library

2

1.6 Unimplemented Libraries and Functions

2

Chapter 2 Touch Library

3

2.1 Overview

3

2.1.1 On-Screen Keyboard and Screen Resize Behavior

3

2.1.2 Event Handling

3

2.2 Library Functions

4

2.2.1 ppi

4

2.2.2 xppi

4

2.2.3 yppi

4

2.2.4 enabled

4

2.2.5 isKeyboardAvailable

5

2.2.6 isKeyboardVisible

5

2.2.7 showKeyboard

5

Chapter 3 2D Editor Library

6

3.1 newRichText

6

3.2 createChemBox

6

3.3 createMathBox

7

3.4 getExpression

7

3.5 getExpressionSelection

7

3.6 getText

7

3.7 hasFocus

8

3.8 isVisible

8

3.9 move

8

3.10 registerFilter

8

3.11 resize

9

3.12 setBorder

9

3.13 setBorderColor

9

3.14 setColorable

9

3.15 setDisable2DinRT

9

3.16 setExpression

9

3.17 setFocus

10

3.18 setFontSize

10

3.19 setMainFont

10

3.20 setReadOnly

11

3.21 setSelectable

11

3.22 setSizeChangeListener

11

ii

<!-- p. 4 -->

3.23 setText

11

3.24 setTextChangeListener

12

3.25 setTextColor

12

3.26 setVisible

12

3.27 setWordWrapWidth

12

Chapter 4 Class Library

13

4.1 class

13

Chapter 5 Clipboard Library

14

5.1 addText

14

5.2 getText

14

Chapter 6 Cursor Library

15

6.1 set

15

6.2 hide

17

6.3 show

17

Chapter 7 Document Library

18

7.1 markChanged

18

Chapter 8 Event Handling

19

8.1 activate

20

8.2 arrowDown

20

8.3 arrowKey

20

8.4 arrowLeft

21

8.5 arrowRight

21

8.6 arrowUp

21

8.7 charIn

21

8.8 backspaceKey

21

8.9 backTabKey

21

8.10 clearKey

22

8.11 construction

22

8.12 contextMenu

22

8.13 copy

22

8.14 create

22

8.15 createMathBox

22

8.16 cut

23

8.17 deactivate

23

8.18 deleteKey

23

8.19 destroy

23

8.20 enterKey

23

8.21 escapeKey

23

8.22 getFocus

23

8.23 getSymbolList

24

8.24 grabDown

24

8.25 grabUp

24

8.26 help

24

8.27 keyboardDown

25

<!-- p. 5 -->

8.28 keyboardUp

25

8.29 loseFocus

25

8.30 mouseDown

25

8.31 mouseMove

25

8.32 mouseUp

25

8.33 paint

26

8.34 paste

26

8.35 propertiesChanged

26

8.36 resize

26

8.37 restore

26

8.38 returnKey

27

8.39 rightMouseDown

27

8.40 rightMouseUp

27

8.41 save

27

8.42 tabKey

28

8.43 timer

28

8.44 varChange

28

Chapter 9 Graphics Library

29

9.1 clipRect

29

9.2 drawArc

29

9.3 drawImage

29

9.4 drawLine

30

9.5 drawPolyLine

30

9.6 drawRect

30

9.7 drawString

30

9.8 fillArc

30

9.9 fillPolygon

30

9.10 fillRect

31

9.11 getStringHeight

31

9.12 getStringWidth

31

9.13 setColorRGB

31

9.14 setFont

31

9.15 setPen

31

Chapter 10 Image Library

32

10.1 new

32

10.2 copy

32

10.3 height

32

10.4 rotate

32

10.5 width

33

Chapter 11 Locale Library

34

11.1 name

34

Chapter 12 Math Library Extension

35

12.1 eval

35

12.2 evalStr

36

12.3 getEvalSettings

36

<!-- p. 6 -->

12.4 setEvalSettings

37

Chapter 13 Module Library

39

Chapter 14 Platform Library

40

14.1 apiLevel

40

14.2 hw

40

14.3 isColorDisplay

40

14.4 isDeviceModeRendering

41

14.5 isTabletModeRendering

41

14.6 registerErrorHandler

41

14.7 window

41

14.7.1 height and width

41

14.7.2 invalidate

41

14.7.3 setBackgroundColor

42

14.7.4 setFocus

42

14.7.5 getScrollHeight

42

14.7.6 setScrollHeight

42

14.7.7 displayInvalidatedRectangles

42

14.8 withGC

43

14.9 getDeviceID

43

Chapter 15 String Library Extension

44

15.1 split

44

15.2 uchar

44

15.3 usub

44

15.4 pack

44

15.5 unpack

45

Chapter 16 Timer Library

46

16.1 getMilliSecCounter

46

16.2 start

46

16.3 stop

46

Chapter 17 Tool Palette Library

47

17.1 register

47

17.2 enable

47

17.3 enableCut

48

17.4 enableCopy

48

17.5 enablePaste

48

Chapter 18 Variable Library

49

18.1 list

49

18.2 makeNumericList

49

18.3 monitor

49

18.4 recall

49

18.5 recallAt

50

18.6 recallStr

50

18.7 store

50

<!-- p. 7 -->

18.8 storeAt

50

18.9 unmonitor

50

Chapter 19 Physics Library

51

19.1 Miscellaneous routines

51

19.1.1 INFINITY

51

19.1.2 momentForBox

51

19.1.3 momentForCircle

51

19.1.4 momentForPoly

52

19.1.5 momentForSegment

52

19.2 Vectors

52

19.2.1 Vect

52

19.2.2 add

53

19.2.3 clamp

53

19.2.4 cross

53

19.2.5 dist

54

19.2.6 distsq

54

19.2.7 dot

54

19.2.8 eql

54

19.2.9 length

55

19.2.10 lengthsq

55

19.2.11 lerp

55

19.2.12 lerpconst

55

19.2.13 mult

56

19.2.14 near

56

19.2.15 neg

56

19.2.16 normalize

56

19.2.17 normalizeSafe

57

19.2.18 perp

57

19.2.19 project

57

19.2.20 rotate

57

19.2.21 rperp

57

19.2.22 setx

58

19.2.23 sety

58

19.2.24 slerp

58

19.2.25 slerpconst

59

19.2.26 sub

59

19.2.27 toangle

59

19.2.28 unrotate

59

19.2.29 x

60

19.2.30 y

60

19.3 Bounding Boxes

60

19.3.1 BB

60

19.3.2 b

60

19.3.3 clampVect

61

19.3.4 containsBB

61

19.3.5 containsVect

61

19.3.6 expand

61

19.3.7 intersects

62

<!-- p. 8 -->

19.3.8 l

62

19.3.9 merge

62

19.3.10 setb

62

19.3.11 r

63

19.3.12 setl

63

19.3.13 setr

63

19.3.14 sett

63

19.3.15 t

64

19.3.16 wrapVect

64

19.4 Bodies

64

19.4.1 Body

64

19.4.2 activate

64

19.4.3 angle

65

19.4.4 angVel

65

19.4.5 applyForce

65

19.4.6 applyImpulse

65

19.4.7 data

66

19.4.8 force

66

19.4.9 isRogue

66

19.4.10 isSleeping

66

19.4.11 local2World

67

19.4.12 kineticEnergy

67

19.4.13 mass

67

19.4.14 moment

67

19.4.15 pos

67

19.4.16 resetForces

68

19.4.17 rot

68

19.4.18 setAngle

68

19.4.19 setAngVel

68

19.4.20 setData

69

19.4.21 setForce

69

19.4.22 setMass

69

19.4.23 setMoment

70

19.4.24 setPos

70

19.4.25 setPositionFunc

70

19.4.26 setTorque

70

19.4.27 setVel

71

19.4.28 setVelocityFunc

71

19.4.29 setVLimit

71

19.4.30 setWLimit

72

19.4.31 sleep

72

19.4.32 sleepWithGroup

72

19.4.33 torque

73

19.4.34 updatePosition

73

19.4.35 updateVelocity

73

19.4.36 vel

74

19.4.37 vLimit

74

19.4.38 wLimit

74

<!-- p. 9 -->

19.4.39 world2Local

74

19.5 Shapes

74

19.5.1 BB

75

19.5.2 body

75

19.5.3 collisionType

75

19.5.4 data

75

19.5.5 friction

75

19.5.6 group

76

19.5.7 layers

76

19.5.8 rawBB

76

19.5.9 restitution

76

19.5.10 sensor

77

19.5.11 setCollisionType

77

19.5.12 setData

77

19.5.13 setFriction

77

19.5.14 setGroup

78

19.5.15 setLayers

78

19.5.16 setRestitution

78

19.5.17 setSensor

78

19.5.18 setSurfaceV

79

19.5.19 surfaceV

79

19.6 Circle Shapes

79

19.6.1 CircleShape

79

19.6.2 offset

80

19.6.3 radius

80

19.7 Polygon Shapes

80

19.7.1 PolyShape

80

19.7.2 numVerts

80

19.7.3 points

81

19.7.4 vert

81

19.8 Segment Shapes

81

19.8.1 SegmentShape

81

19.8.2 a

82

19.8.3 b

82

19.8.4 normal

82

19.8.5 radius

82

19.9 Spaces

82

19.9.1 Space

83

19.9.2 addBody

83

19.9.3 addConstraint

83

19.9.4 addCollisionHandler

83

19.9.5 addPostStepCallback

84

19.9.6 addShape

84

19.9.7 addStaticShape

85

19.9.8 damping

85

19.9.9 data

85

19.9.10 elasticIterations

85

19.9.11 gravity

85

<!-- p. 10 -->

19.9.12 idleSpeedThreshold

86

19.9.13 iterations

86

19.9.14 rehashShape

86

19.9.15 rehashStatic

86

19.9.16 removeBody

86

19.9.17 removeConstraint

87

19.9.18 removeShape

87

19.9.19 removeStaticShape

87

19.9.20 resizeActiveHash

87

19.9.21 resizeStaticHash

88

19.9.22 setDamping

88

19.9.23 setData

88

19.9.24 setElasticIterations

89

19.9.25 setGravity

89

19.9.26 setIdleSpeedThreshold

89

19.9.27 setIterations

89

19.9.28 setSleepTimeThreshold

90

19.9.29 sleepTimeThreshold

90

19.9.30 step

91

19.10 Constraints

91

19.10.1 Damped Rotary Spring

91

19.10.2 Damped Spring

92

19.10.3 Gear Joint

92

19.10.4 Groove Joint

93

19.10.5 Pin Joint

93

19.10.6 Pivot Joint

94

19.10.7 Ratchet Joint

94

19.10.8 Rotary Limit Joint

94

19.10.9 Simple Motor

95

19.10.10 Slide Joints

95

19.11 Arbiters and Collision Pairs

96

19.11.1 #

96

19.11.2 a

96

19.11.3 b

96

19.11.4 bodies

96

19.11.5 depth

97

19.11.6 elasticity

97

19.11.7 friction

97

19.11.8 impulse

97

19.11.9 isFirstContact

97

19.11.10 normal

98

19.11.11 point

98

19.11.12 setElasticity

98

19.11.13 setFriction

98

19.11.14 shapes

99

19.11.15 totalImpulse

99

19.11.16 totalImpulseWithFriction

99

19.12 Shape Queries

99

<!-- p. 11 -->

19.12.1 pointQuery

99

19.12.2 segmentQuery

100

19.13 Space Queries

100

19.13.1 pointQuery

100

19.13.2 pointQueryFirst

100

19.13.3 segmentQuery

101

19.13.4 segmentQueryFirst

101

19.14 SegmentQueryInfo

102

19.14.1 hitDist

102

19.14.2 hitPoint

102

Chapter 20 Bluetooth® Smart Library

103

20.1 Bluetooth® LE

103

20.1.1 addStateListener

103

20.1.2 removeStateListener

104

20.1.3 pack

104

20.1.4 unpack

104

20.1.5 Format Specifier for pack and unpack

104

20.2 Bluetooth® LE Central

105

20.2.1 startScanning

105

20.2.2 stopScanning

106

20.2.3 isScanning

107

20.3 Peripheral Class

107

20.3.1 getName

107

20.3.2 getState

107

20.3.3 connect

108

20.3.4 disconnect

109

20.3.5 discoverServices

109

20.3.6 getServices

110

20.4 Service Class

110

20.4.1 getUUID

110

20.4.2 discoverCharacteristics

110

20.4.3 getCharacteristics

111

20.5 Characteristic Class

111

20.5.1 getUUID

111

20.5.2 setValueUpdateListener

111

20.5.3 setWriteCompleteListener

112

20.5.4 read

112

20.5.5 setNotify

113

20.5.6 getValue

113

20.5.7 write

113

Chapter 21 Asynchronous Serial Interface

114

21.1 require 'asi'

114

21.2 addStateListener

114

21.3 removeStateListener

115

21.4 isScanning

115

21.5 startScanning

115

21.6 stopScanning

116

<!-- p. 12 -->

21.7 Port Class

116

21.7.1 getName

116

21.7.2 getIdentifier

116

21.7.3 getState

116

21.7.4 setBaudRate

117

21.7.5 connect

117

21.7.6 disconnect

118

21.7.7 setWriteListener

118

21.7.8 write

119

21.7.9 setReadListener

119

21.7.10 setReadTimeout

120

21.7.11 read

120

21.7.12 getValue

120

Appendix A Script Compatibility

121

A.1 Backward and Forward Compatibility

121

A.1.1 Document Compatibility

121

A.1.2 Scripting Compatibility

121

A.2 Creating Scripts for a Future Software Release

122

A.3 Platform Compatibility

122

Appendix B Deprecated API Functions and API Behavior

123

B.1 Image Library

123

B.2 Platform Library

123

B.2.1 gc

123

B.3 Platform Library

124

B.3.1 drawString Vertical Alignment

124

B.4 Requested API Level

124

Index

125

<!-- p. 13 -->

#### List of Tables

Table 2.1: Gesture to event handler mapping

3

Table 3.1: 2D editor markup language

6

Table 20.1: Format specifier for pack and unpack

105

Table A.1: Mapping between API level and TI-Nspire™ software version

122

Table A.2: Overview about platform incompatibilities

122

<!-- p. 14 -->

#### Listings

Listing 3.1: Default Values of a new 2D Rich Text Editor

6

Listing 3.2: Example 1 for getExpressionSelection()

7

Listing 3.3: Example 2 for getExpressionSelection()

7

Listing 3.4: Example for D2Editor:registerFilter()

8

Listing 3.5: Example 1 for D2Editor:setExpression

10

Listing 3.6: Example 2 for D2Editor:setExpression

10

Listing 4.1: Class Library Example

13

Listing 8.1: Event Handler Example

19

Listing 8.2: Example for getSymbolList

24

Listing 12.1: Converting a Lua Number to a String to be Used in math.eval() (E Notation)

35

Listing 12.2: math.evalStr() Returning Result in E Notation

36

Listing 12.3: math.evalStr() Returning Negative Numbers

36

Listing 12.4: TI-Nspire™ Software Default Settings Returned by getEvalSettings

37

Listing 12.5: Calling math.setEvalSettings() using a table with names

37

Listing 12.6: Calling math.setEvalSettings() using a table with ordinal number

37

Listing 12.7: Calling math.setEvalSettings() using a table with combined names and numbers

37

Listing 14.1: Example of Using withGC() to get the Pixel Length and Height of a String

43

Listing 15.1: Examples for string.usub()

44

Listing 15.2: Example Showing the use of string.pack()

45

Listing 15.3: Concatenation of Multiple calls to string.pack()

45

Listing 15.4: Example Showing the use of string.unpack()

45

Listing 15.5: Splitting Unpacking into Multiple calls to string.unpack()

45

Listing 17.1: Registering a Tool Palette

47

Listing 18.1: Example for Accessing a Matrix via the Variable Library

49

Listing 19.1: Spherical Linear Interpolation Example

58

Listing 19.2: Example for physics.Body:setVelocityFunc()

71

Listing 19.3: The Form of the Callback Table for physics.Space:addCollisionHandler()

83

<!-- p. 15 -->

Listing A.1: Authoring for a Future Software Release for the Example of Touch 122 Listing B.1: Use of the static GC in platform.apiLevel = '1.0' 123

iii

<!-- p. 16 -->

#### List of Figures

Figure 8.1: Open Document Sequence Chart 20 Figure 20.1: Bluetooth® LE Scanning Procedure 107

iv
