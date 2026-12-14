# DPB mod 1.0.69: parte de OBSIDIAN DISK (Prime)
# Ultimate v203: sigue el suelo: el disco va a 1 bloque sobre el suelo (heightmap + 1), maximo 0.5 bloques por tick; si el suelo cambia mas de 3 bloques (pincho, pilar o vacio) mantiene la altura / ejecutor: marcador dke.osl.c / forzar: /function dke:force/obsidian_disk
execute positioned over motion_blocking_no_leaves run summon minecraft:marker ~ ~ ~ {Tags:["dke.osl.g"]}
execute store result score $gy dke.osl run data get entity @e[type=minecraft:marker,tag=dke.osl.g,limit=1] Pos[1] 100
kill @e[type=minecraft:marker,tag=dke.osl.g]
scoreboard players add $gy dke.osl 100
execute store result score $cy dke.osl run dpbhook dget y 100
scoreboard players operation $gy dke.osl -= $cy dke.osl
execute if score $gy dke.osl matches 301.. run return 0
execute if score $gy dke.osl matches ..-301 run return 0
execute if score $gy dke.osl matches 51.. run scoreboard players set $gy dke.osl 50
execute if score $gy dke.osl matches ..-51 run scoreboard players set $gy dke.osl -50
scoreboard players operation $cy dke.osl += $gy dke.osl
execute store result entity @s Pos[1] double 0.01 run scoreboard players get $cy dke.osl
