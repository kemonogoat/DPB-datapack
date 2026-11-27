# Como el marcador dke.eggw (v308): animacion de muerte de Chaos Prison, SIN huevo y con las particulas subiendo (espiral de 4 brazos + columna central). Dura 100 ticks; despues aparece el huevo
scoreboard players add @s dke.f1b 1
tp @s ~ ~ ~ ~23 ~
execute rotated as @s positioned ^ ^ ^3 run function dke:compat/death_arm
execute rotated as @s rotated ~90 0 positioned ^ ^ ^6 run function dke:compat/death_arm
execute rotated as @s rotated ~180 0 positioned ^ ^ ^3 run function dke:compat/death_arm
execute rotated as @s rotated ~270 0 positioned ^ ^ ^6 run function dke:compat/death_arm
particle minecraft:end_rod ~ ~ ~ 0 1 0 0.9 0 force
particle minecraft:end_rod ~0.3 ~ ~ 0 1 0 0.6 0 force
particle minecraft:end_rod ~-0.3 ~ ~ 0 1 0 0.6 0 force
particle minecraft:totem_of_undying ~ ~ ~ 0.4 0.2 0.4 0.5 2 force
execute if score @s dke.f1b matches 50 run particle minecraft:flash ~ ~1 ~ 0 0 0 0 1 force
execute if score @s dke.f1b matches 100.. run function dke:compat/egg_birth
