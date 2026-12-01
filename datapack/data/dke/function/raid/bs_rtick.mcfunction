# Ultimate v172: el fragmento/estrella sube levitando cada vez mas rapido con particulas de su color; a los 120 ticks se va con un destello / ejecutor: item_display dke.rbr / forzar: automatico (raid/tick)
scoreboard players add @s dke.rpt 1
execute if score @s dke.rpt matches ..60 run tp @s ~ ~0.06 ~
execute if score @s dke.rpt matches 61..100 run tp @s ~ ~0.15 ~
execute if score @s dke.rpt matches 101.. run tp @s ~ ~0.35 ~
execute if entity @s[tag=dke.rbrw] run particle minecraft:sculk_soul ~ ~ ~ 0.2 0.2 0.2 0.01 1 force @a[distance=..200]
execute if entity @s[tag=dke.rbrt] run particle minecraft:end_rod ~ ~ ~ 0.2 0.2 0.2 0.01 1 force @a[distance=..200]
execute if score @s dke.rpt matches 120.. run particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force @a[distance=..200]
execute if score @s dke.rpt matches 120.. run playsound minecraft:block.amethyst_block.resonate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 1.6 0.3
execute if score @s dke.rpt matches 120.. run kill @s
