# esfera pequena de las particulas del proyectil durante 20 ticks (1 s); se puede tocar. Al acabar vuelve a salir hacia el jugador
scoreboard players add @s dke.lst 1
particle minecraft:dust{color:[0.55,0.85,1.0],scale:1.2} ~ ~ ~ 0.3 0.3 0.3 0 8 force @a[distance=..64]
particle minecraft:snowflake ~ ~ ~ 0.3 0.3 0.3 0.02 4 force @a[distance=..64]
execute positioned ~ ~-0.9 ~ if entity @a[gamemode=!spectator,distance=..0.8,limit=1] run return run function dke:cr/ib_hit
execute if score @s dke.lst matches 1..16 run function dke:cr/ib_aim
execute if score @s dke.lst matches 20.. run function dke:cr/ib_refire
