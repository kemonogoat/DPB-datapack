tp @s ^ ^ ^0.8
tag @s remove dke.omt.f
tag @s add dke.omt.st
execute if entity @s[tag=dke.omt.g] run playsound minecraft:item.trident.hit_ground hostile @a[distance=..64] ~ ~ ~ 2.1 1
# azules: sonido de impacto local (volumen 1 = se oye a ~16 bloques)
execute unless entity @s[tag=dke.omt.g] run playsound minecraft:item.trident.hit_ground hostile @a[distance=..20] ~ ~ ~ 0.7 1
particle minecraft:poof ~ ~ ~ 0.3 0.3 0.3 0.05 10 force @a[distance=..64]
function dke:omt/draw
