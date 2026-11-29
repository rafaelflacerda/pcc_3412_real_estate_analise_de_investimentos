---
id: "lua-api/a-2-creating-scripts-for-a-future-software-release"
manual: "TI-Nspire Lua Scripting API Reference Guide"
caminho: "Appendix A Script Compatibility > A.2 Creating Scripts for a Future Software Release + A.3 Platform Compatibility"
paginas: [138]
palavras_chave: ["A.2 Creating Scripts for a Future Software Release", "A.3 Platform Compatibility", "platform.apiLevel", "touch.enabled", "functiontouch.enabled", "functiontouch.isKeyboardAvailable", "functiontouch.enable", "on.grabDown", "on.grabUp", "on.returnKey", "on.contextMenu", "on.rightMouseDown"]
anterior: "lua-api/appendix-a-script-compatibility.md"
proximo: "lua-api/appendix-b-deprecated-api-functions-and-api-behavior.md"
---

<!-- p. 138 -->

# A.2 Creating Scripts for a Future Software Release

There might be times when a new version of TI-Nspire™ software with a higher API Level is released, but it does not contain a development environment. In this case, the new functions of the higher API level must be used conditionally at run time. In addition, the authoring process might become a two-step approach. After first authoring the script and saving the document on the authoring platform, it might be that TI-Nspire™ software marks the document dirty when opened first on the target API level platform. When this happens please save the script on the target platform. Saving the document in such a case will be the second step of the authoring process. Once this second step is completed for a specific document it will be usually not be requested again.

An example of how this can be accomplished for the touch library when developing with OS version 3.2 is shown in Listing A.1 . This Lua snippet should be the first section in the script. The touch library is not defined in platform.apiLevel = '2.0' but in all future releases.

Table A.1: Mapping between API level and TI-Nspire™ software version

API

Level

Software

Version

Comment

'1.0'.

3.1

Initial release supporting Lua scripting.

'2.0'.

3.2

Major update containing physics and many other new binding.

'2.2'.

3.4

Introduction of low-level support for touch platforms.

'2.3'.

3.6

Image resources.

'2.4'.

3.7

Support for background color and painted rectangle.

'2.5'.

3.11

Bluetooth LE.

'2.6'.

4.1

Bluetooth LE added APIs - Advertisement data, RSSI, timeout for connect procedure.

'2.7'.

4.2

Asynchronous Serial Interface.

```
platform.apiLevel = '2.2'
iftouch then
    if not touch.enabled then
        functiontouch.enabled() return true end
        functiontouch.isKeyboardAvailable() return true end
    end
else
    touch = {}
    functiontouch.enable() returnfalseend
end
```

Listing A.1: Authoring for a Future Software Release for the Example of Touch

## A.3 Platform Compatibility

A script author usually prefers to write scripts that are platform independent. Unfortunately this is not true for every feature supported by all platforms. Table A.2 shows the major differences. It is the script authors choice to avoid them, use them on selected platforms only, or try to achieve a seamless user experience across all platforms. In the latter case, authors should test scripts on all platforms.

Table A.2: Overview about platform incompatibilities

Feature

Desktop

Handheld

Touch Platform

on.grabDown

on.grabUp

Supported, (x, y) == (0, 0) Supported, same as Desktop if no mouse visible Not supported

on.returnKey() Not supported

Supported

Supported

Context Menu on.contextMenu()

on.rightMouseDown()

on.rightMouseUp()

on.contextMenu()

Not supported
