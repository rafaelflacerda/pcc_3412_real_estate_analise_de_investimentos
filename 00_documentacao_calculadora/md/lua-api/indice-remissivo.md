---
id: "lua-api/indice-remissivo"
manual: "TI-Nspire Lua Scripting API Reference Guide"
caminho: "Index"
paginas: [141, 142, 143, 144]
palavras_chave: ["Index"]
anterior: "lua-api/appendix-b-deprecated-api-functions-and-api-behavior.md"
proximo: null
---

<!-- p. 141 -->

# Index

#### 2

2D Editor Library 6 createChemBox 6 createMathBox 7 getExpressions 7 getExpressionsSelection 7 getText 7 hasFocus 8 isVisible 8 move 8 newRichText 6 registerFilter 8 rezize 9 setBorder 9 setBorderColor 9 setColorable 9 setDisable2DinRT 9 setExpression 9 setFocus 10 setFontSize 10 setMainFont 10 setReadOnly 11 setSelectable 11 setSizeChangeListener 11 setText 11 setTextChangeListener 12 setTextColor 12 setVisible 12 setWordWrapWidth 12

#### A

Appendix A Backward and Forward Compatibility 121 Creating Scripts for a Future Software Release 122 Document Compatibility 121 Platform Compatibility 122 Script Compatibility 121 Scripting Compatibility 121 Appendix B Deprecated API Functions and API Behavior 123 Image Library 123 Platform Library 123-124 drawStringVerticleAlignment 124 gc 123 Requested API Level 124 ASI Library addStateListener 114-115 Asynchronous Serial Interface 114 isScanning 115 Port Class 116 connect 117 disconnect 118 getIdentifier 116 getName 116 getState 116 getValue 120

read

120

setBaudRate

117

setReadListener

119

setReadTimeout

120

setWriteListener

118

write

119

#### require 'asi' 114

startScanning

115

stopScanning

116

#### B

Bluetooth® Smart Library 103 Bluetooth® LE 103 addStateListener 103 Format Specifier for pack and unpack 104 pack 104 removeStateListener 104 startScanning 105 unpack 104 Bluetooth® LE Central 105 isScanning 107 stopScanning 106 Characteristic Class 111 getUUID 111 getValue 113 read 112 setNotify 113 setValueUpdatedListener 111 setWriteCompleteListener 112 write 113 Peripheral Class 107 connect 108 disconnect 109 discoverServices 109 getName 107 getServices 110 getState 107 Service Class 110 discoverCharacteristics 110 getCharacteristics 111 getUUID 110

#### C

Class Library 13 class 13 Clipboard Library 14 addText 14 getText 14 Cursor Library 15 hide 17 set 15 show 17

#### D

Document Library 18 markChanged 18

#### E

Event Handling

19

activate

20

arrowDown

20

arrowKey

20

125 Index

<!-- p. 142 -->

arrowLeft 21 arrowRight 21 arrowUp 21 backspaceKey 21 backTabKey 21 charIn 21 clearKey 22 construction 22 contextMenu 22 copy 22 create 22 createMathBox 22 cut 23 deactivate 23 deleteKey 23 destroy 23 enterKey 23 escapeKey 23 getFocus 23 getSymbolList 24 grabDown 24 grabUp 24 help 24 keyboardDown 25 keyboardUp 25 loseFocus 25 mouseDown 25 mouseMove 25 mouseUp 25 paint 26 paste 26 propertiesChanged 26 resize 26 restore 26 returnKey 27 rightMouseDown 27 rightMouseUp 27 save 27 tabKey 28 timer 28 varChange 28

#### G

Graphics Library 29 clipRect 29 drawArc 29 drawImage 29 drawLine 30 drawPolyLine 30 drawRect 30 drawString 30 fillArc 30 fillPolygon 30 fillRect 31 getStringHeight 31 getStringWidth 31 setColorRGB 31 setFont 31 setPen 31

#### I

Image Library 32 copy 32 height 32 setPos 70

new 32 rotate 32 width 33

L

List of Figures iv List of Tables i Listings List ii Locale Library 34 name 34

M

Math Library Extension 35 eval 35 evalStr 36 getEvalSettings 36 setEvalSettings 37 Module Library 39

#### P

Physics Library 51 Arbiters and Collision Pairs 96 # 96 a 96 b 96 bodies 96 depth 97 elasticity 97 friction 97 impulse 97 isFirstContact 97 normal 98 point 98 setElasticity 98 setFriction 98 shapes 99 totalImpulse 99 totalImpulseWithFriction 99 Bodies 64 activate 64 angle 65 angVel 65 applyForce 65 applyImpulse 65 Body 64 data 66 force 66 isRogue 66 isSleeping 66 kineticEnergy 67 local2World 67 mass 67 moment 67 pos 67 resetForces 68 rot 68 setAngle 68 setAngVel 68 setData 69 setForce 69 setMass 69 setMoment 70

126 Index

<!-- p. 143 -->

setPositionFunc 70 setTorque 70 setVel 71 setVelocityFunc 71 setVLimit 71 setWLimit 72 sleep 72 sleepWithGroup 72 torque 73 updatePosition 73 updateVelocity 73 vel 74 vLimit 74 wLimit 74 world2Local 74 Bounding Boxes 60 b 60 BB 60 clampVect 61 containsBB 61 containsVect 61 expand 61 intersects 62 l 62 merge 62 r 63 setb 62 setl 63 setr 63 sett 63 t 64 wrapVect 64 Circle Shapes 79 CircleShape 79 offset 80 radius 80 Constraints 91 Damped Rotary Spring 91 Damped Spring 92 Gear Joint 92 Groove Joint 93 Pin Joint 93 Pivot Joint 94 Ratchet Joint 94 Rotary Limit Joint 94 Simple Motor 95 Slide Joints 95 Miscellaneous routines 51 INFINITY 51 momentForBox 51 momentForCircle 51 momentForPoly 52 momentForSegment 52 Polygon Shapes 80 numVerts 80 points 81 PolyShape 80 vert 81 Segment Shapes 81 a 82 b 82 normal 82 radius 82 SegmentShape 81

SegmentQueryInfo 102 hitDist 102 hitPoint 102 Shape Queries 99 pointQuery 99 segmentQuery 100 Shapes 74 BB 75 Bdata 75 body 75 collisionType 75 friction 75 group 76 layers 76 rawBB 76 restitution 76 sensor 77 setCollisionType 77 setData 77 setFriction 77 setGroup 78 setLayers 78 setRestitution 78 setSensor 78 setSurfaceV 79 surfaceV 79 Space Queries 100 pointQuery 100 pointQueryFirst 100 segmentQuery 101 segmentQueryFirst 101 Spaces 82 addBody 83 addCollisionHandler 83 addConstraint 83 addPostStepCallback 84 addShape 84 addStaticShape 85 damping 85 data 85 elasticIterations 85 gravity 85 idleSpeedThreshold 86 iterations 86 rehashShape 86 rehashStatic 86 removeBody 86 removeConstraint 87 removeShape 87 removeStaticShape 87 resizeActiveHash 87 resizeStaticHash 88 setDamping 88 setData 88 setElasticIterations 89 setGravity 89 setIdleSpeedThreshold 89 setIterations 89 setSleepTimeThreshold 90 sleepTimeThreshold 90 Space 83 step 91 Vectors 52 add 53 clamp 53

Index 127

<!-- p. 144 -->

cross 53 dist 54 distq 54 dot 54 eql 54 length 55 lengthsq 55 lerp 55 lerpconst 55 mult 56 near 56 neg 56 normalize 56 normalizeSafe 57 perp 57 project 57 rotate 57 rperp 57 setx 58 sety 58 slerp 58 slerpconst 59 sub 59 toangle 59 unrotate 59 Vect 52 x 60 y 60 Platform Library 40 apiLevel 40 getDeviceID 43 hw 40 isColorDisplay 40 isDeviceModeRendering 41 isTableModeRendering 41 registerErrorHandling 41 window 41 displayInvalidatedRectangles 42 getScrollHeight 42 height and width 41 invalidate 41 setBackgroundColor 42 setFocus 42 setScrollHeight 42 withGC 43

#### S

Standard Libraries 1 Basic Library Functions 1 Coroutine Sub-Library 1 Math Library 2 Module Library 1 String Library 1 Table Library 2 Unimplemented Libraries and Functions 2 String Library Extension 44 pack 44 split 44 uchar 44 unpack 45 usub 44

T

Timer Library 46 getMilliSecCounter 46 start 46 stop 46 Tool Palette Library 47 enable 47 enableCopy 48 enableCut 48 enablePaste 48 register 47 Touch Library 3 Library Functions 4 enabled 4 isKeyboardAvaliable 5 isKeyboardVisible 5 ppi 4 showKeyboard 5 xppi 4 yppi 4 Overview 3 Event Handling 3 On-Screen Keyboard and Screen Resize Behavior 3

#### V

Variable Library 49 list 49 makeNumericList 49 monitor 49 recall 49 recallAt 50 recallStr 50 store 50 storeAt 50 unmonitor 50
