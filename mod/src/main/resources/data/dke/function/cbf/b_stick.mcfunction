# Ultimate v220: la vara gigante se clava en el suelo 15 s (dke.cbf.st); si un jugador la toca explota / ejecutor: item_display dke.cbf.bp / forzar: /function dke:force/chimera_fire
tag @s remove dke.cbf.bp
tag @s add dke.cbf.st
scoreboard players set @s dke.cbf 0
function dke:cbf/vfx {c:"untrail @s"}
function dke:cbf/vfx {c:"ring ~ ~0.2 ~ ff7a1a 4 14"}
function dke:cbf/vfx {c:"sparks ~ ~0.3 ~ ffa020 24 0.6 20"}
playsound minecraft:item.trident.hit_ground hostile @a[distance=..64] ~ ~ ~ 3 0.5
