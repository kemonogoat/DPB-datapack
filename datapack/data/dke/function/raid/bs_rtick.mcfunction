# Ultimate v179: el fragmento/estrella de la raid sube levitando 100 ticks y se queda flotando en el cielo con glow y particulas (espera la intro de Chaos Prison: p1s/rl_take) / ejecutor: item_display dke.rbr / forzar: automatico (raid/bs_tick, p1s/tick en la etapa 2)
scoreboard players add @s dke.rpt 1
execute if score @s dke.rpt matches ..60 run tp @s ~ ~0.06 ~
execute if score @s dke.rpt matches 61..100 run tp @s ~ ~0.15 ~
execute if score @s dke.rpt matches 101.. run scoreboard players set @s dke.rpt 101
execute if entity @s[tag=dke.rbrw] run particle minecraft:sculk_soul ~ ~ ~ 0.2 0.2 0.2 0.01 1 force @a[distance=..200]
execute if entity @s[tag=dke.rbrt] run particle minecraft:end_rod ~ ~ ~ 0.2 0.2 0.2 0.01 1 force @a[distance=..200]
execute if score @s dke.rpt matches 100 run particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force @a[distance=..200]
execute if score @s dke.rpt matches 100 run playsound minecraft:block.amethyst_block.resonate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 1.6 0.3
