# Ejecutor: mina de viento (item_display). Explota si un jugador se acerca a 2,5 bloques o a los 5 s (100 ticks)
scoreboard players add @s dke.f1b 1
execute if entity @a[distance=..2.5,gamemode=!spectator,limit=1] run return run function dke:f1/wmine_boom
execute if score @s dke.f1b matches 100.. run function dke:f1/wmine_boom
