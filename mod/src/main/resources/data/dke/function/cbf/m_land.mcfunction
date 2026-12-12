# Ultimate v220: el magma cae: 1 bloque de fuego vanilla encima del bloque donde cae (si cabe) y chispas / ejecutor: block_display dke.cbf.m / forzar: /function dke:force/chimera_fire
execute align xyz positioned ~0.5 ~1.5 ~0.5 if block ~ ~ ~ #minecraft:replaceable unless block ~ ~ ~ minecraft:water run setblock ~ ~ ~ minecraft:fire
function dke:cbf/vfx {c:"sparks ~ ~0.5 ~ ff6a10 10 0.35 16"}
playsound minecraft:block.lava.extinguish hostile @a[distance=..48] ~ ~ ~ 1 0.8
kill @s
