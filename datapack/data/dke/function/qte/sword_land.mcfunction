# Ultimate v139: impacto: la espada queda clavada, sonido, polvo y tiembla 8 ticks. Ejecutor: espada dke.qs.f. Forzar: /function dke:qte/test_sword
execute store result entity @s Pos[1] double 0.01 run scoreboard players get $t dke.qs
tag @s remove dke.qs.f
tag @s add dke.qs.l
scoreboard players set $w dke.qs 8
playsound minecraft:item.trident.hit_ground player @a[distance=..32] ~ ~ ~ 1.5 0.7
playsound minecraft:block.anvil.land player @a[distance=..32] ~ ~ ~ 0.5 1.6
playsound minecraft:entity.generic.explode player @a[distance=..32] ~ ~ ~ 0.35 1.8
particle minecraft:block{block_state:"minecraft:end_stone"} ~ ~-0.4 ~ 0.5 0.1 0.5 0.2 40 force
particle minecraft:poof ~ ~-0.4 ~ 0.4 0.05 0.4 0.04 15 force
particle minecraft:crit ~ ~-0.2 ~ 0.3 0.1 0.3 0.4 20 force
