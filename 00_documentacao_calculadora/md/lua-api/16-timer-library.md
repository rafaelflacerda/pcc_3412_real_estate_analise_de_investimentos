---
id: "lua-api/16-timer-library"
manual: "TI-Nspire Lua Scripting API Reference Guide"
caminho: "Chapter 16 Timer Library + 16.1 getMilliSecCounter + 16.2 start + 16.3 stop"
paginas: [62]
palavras_chave: ["Chapter 16 Timer Library", "16.1 getMilliSecCounter", "16.2 start", "16.3 stop", "on.timer", "timer.getMilliSecCounter", "platform.apiLevel", "timer.start", "timer.stop", "timer()", "getMilliSecCounter()", "start()"]
anterior: "lua-api/15.5-unpack.md"
proximo: "lua-api/17-tool-palette-library.md"
---

<!-- p. 62 -->

# Chapter 16 Timer Library

Each script application has one timer at its disposal. The timer resolution depends on the platform. It is about 0.02 second on the handheld. Please be cautious with short timer periods on the handheld.

The script application should implement the on.timer() function to respond to timer expiration.

The timer continues to send ticks to the script application even when its window is not visible on the screen.

The timer is stopped automatically when the document containing the script application is closed or if the script application is deleted from the document.

## 16.1 getMilliSecCounter

```
timer.getMilliSecCounter()
```

Returns the value of the internal millisecond counter. The counter rolls over to zero when it passes 232 milliseconds.

Introduced in platform.apiLevel = '1.0'

## 16.2 start

```
timer.start(period)
```

Starts the timer with the given period in seconds. The period must be ≥ 0.01 (10 ms). If the timer is already running when this routine is called, the timer is reset to the new period.

Introduced in platform.apiLevel = '1.0'

#### Caution

timer.start() should not be called when processing an on.timer() event unless it is the final statement before the on.timer() event completes.

## 16.3 stop

```
timer.stop()
```

Stops the timer.

Introduced in platform.apiLevel = '1.0'
