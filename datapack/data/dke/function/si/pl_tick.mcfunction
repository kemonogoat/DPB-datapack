# Ultimate v180: cada perla: gira, sube y baja, brilla; si un jugador esta a 2 bloques desaparece / ejecutor: perla dke.si.pl / forzar: automatico
execute if entity @a[distance=..2.5,gamemode=!spectator,limit=1] run return run function dke:si/pl_take
tp @s ~ ~ ~ ~5 ~
execute store result score #b dke.si run time query gametime
scoreboard players operation #b dke.si %= #40 dke.si
execute if score #b dke.si matches 0 run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{translation:[0f,0.25f,0f]}}
execute if score #b dke.si matches 20 run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{translation:[0f,0f,0f]}}
execute if score #b dke.si matches 5 run particle minecraft:portal ~ ~ ~ 0.15 0.2 0.15 0.4 6 force
execute if score #b dke.si matches 25 run particle minecraft:end_rod ~ ~0.2 ~ 0.15 0.15 0.15 0.01 1 force
