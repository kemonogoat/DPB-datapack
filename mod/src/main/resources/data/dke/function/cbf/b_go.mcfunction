# Ultimate v220: lanza la vara gigante (1,4 bloques/tick, sigue girando) / ejecutor: item_display dke.cbf.or (mirando al objetivo) / forzar: /function dke:force/chimera_fire
tp @s ~ ~ ~ ~ ~
tag @s remove dke.cbf.or
tag @s add dke.cbf.bp
scoreboard players set @s dke.cbf 0
function dke:cbf/vfx {c:"trail @s ffa020 1.6 14 3.2"}
function dke:cbf/vfx {c:"flash ~ ~ ~ ffd070 8 8"}
playsound minecraft:entity.blaze.shoot hostile @a[distance=..96] ~ ~ ~ 3 0.6
playsound minecraft:item.trident.throw hostile @a[distance=..96] ~ ~ ~ 3 0.6
