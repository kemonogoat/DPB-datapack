# Ultimate v220: vara gigante nueva: estela, destello y sonido / ejecutor: item_display dke.cbf.or / forzar: /function dke:force/chimera_fire
tag @s remove dke.cbf.on
scoreboard players set @s dke.cbf 0
function dke:cbf/vfx {c:"trail @s ff8a1a 1.1 10 3"}
function dke:cbf/vfx {c:"flash ~ ~ ~ ffb040 7 10"}
playsound minecraft:entity.blaze.ambient hostile @a[distance=..96] ~ ~ ~ 3 0.6
