# Cae al instante hasta el suelo y se clava (punta 1,6 bajo la superficie, ligeramente inclinada)
tag @s remove dke.gsp.w
# Ultimate v122: rastro de luz e impacto dorado. Forzar: /function dke:force/golden_spear
execute unless entity @s[tag=dke.gsp.q] run function dke:gsp/fall_fx
tag @s add dke.gsp.s
execute positioned over motion_blocking run tp @s ~ ~-1.6 ~
data modify entity @s Rotation[1] set value -80.0f
execute store result entity @s Rotation[0] float 1 run random value -180..180
execute unless entity @s[tag=dke.gsp.q] run playsound minecraft:item.trident.riptide_3 hostile @a[distance=..64] ~ ~ ~ 2.1 1
particle minecraft:crit ~ ~1.2 ~ 0.4 0.3 0.4 0.3 20 force @a[distance=..64]
particle minecraft:poof ~ ~1.2 ~ 0.3 0.1 0.3 0.05 10 force @a[distance=..64]
function dke:gsp/full
function dke:gsp/touch
