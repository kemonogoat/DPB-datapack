# Ultimate v119: estallido de fuego o hielo donde choca el disparo. Ejecutor: punto de impacto. Forzar: /function dke:force/furious_shot
particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force @a[distance=..160]
$particle minecraft:$(p) ~ ~ ~ 0.4 0.4 0.4 0.12 25 force @a[distance=..160]
$particle minecraft:dust{color:$(c),scale:2.0} ~ ~ ~ 0.6 0.6 0.6 0 20 force @a[distance=..160]
