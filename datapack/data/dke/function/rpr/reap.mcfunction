# Ultimate v115: ultimo tajo: explosion de almas, flash, anillos de dust rojo/negro y fx.rpr.reap. Ejecutor: jugador objetivo. Forzar: /function dke:force/reaper
playsound dke:fx.rpr.reap hostile @a[distance=..96] ~ ~ ~ 4 1
particle minecraft:flash ~ ~1 ~ 0 0 0 0 1 force @a[distance=..96]
particle minecraft:soul ~ ~1 ~ 0.4 0.6 0.4 0.12 30 force @a[distance=..96]
particle minecraft:sculk_soul ~ ~1 ~ 0.3 0.5 0.3 0.1 20 force @a[distance=..96]
$particle minecraft:dust{color:$(rc),scale:2.2} ~ ~1 ~ 1.4 0.8 1.4 0 40 force @a[distance=..96]
$particle minecraft:dust{color:$(bk),scale:1.8} ~ ~1 ~ 1.8 1.0 1.8 0 30 force @a[distance=..96]
particle minecraft:sweep_attack ~ ~1 ~ 1.0 0.3 1.0 0 6 force @a[distance=..96]
