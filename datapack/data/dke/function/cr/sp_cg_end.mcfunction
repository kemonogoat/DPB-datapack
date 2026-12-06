# Ultimate v221: fin de la jaula con explosion amarilla del mod; ejecutor: marcador de la jaula / forzar: Crystal Raid o Chimera
playsound minecraft:block.beacon.deactivate hostile @a[distance=..60] ~ ~ ~ 1.5 1.5
function dke:dv/c {c:"burst ~ ~1.5 ~ fff27a 2"}
kill @e[type=minecraft:item_display,tag=dke.cr.cgr,distance=..4]
kill @s
