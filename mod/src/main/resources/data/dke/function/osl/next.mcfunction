# DPB mod 1.0.69: parte de OBSIDIAN DISK (Prime)
# Ultimate v205: TRIANGULO: marca la siguiente torre: tras A ($n 1) la mas cercana a 120 grados de A alrededor del centro (0,0), tras B ($n 2) la de 240 grados, tras C ($n 3) vuelve a A (dke.osl.a); activa la linea ($ln 1) / ejecutor: global / forzar: /function dke:force/obsidian_disk
tag @e[type=minecraft:marker,tag=dke.crystal] remove dke.osl.nx
execute if score $n dke.osl matches 1 as @e[type=minecraft:marker,tag=dke.osl.a,limit=1] at @s positioned 0 ~ 0 facing entity @s feet rotated ~120 0 positioned ^ ^ ^64 as @e[type=minecraft:marker,tag=dke.crystal,tag=!dke.osl.a,sort=nearest,limit=1] run tag @s add dke.osl.nx
execute if score $n dke.osl matches 2 as @e[type=minecraft:marker,tag=dke.osl.a,limit=1] at @s positioned 0 ~ 0 facing entity @s feet rotated ~240 0 positioned ^ ^ ^64 as @e[type=minecraft:marker,tag=dke.crystal,tag=!dke.osl.a,tag=!dke.osl.cur,sort=nearest,limit=1] run tag @s add dke.osl.nx
execute if score $n dke.osl matches 3 run tag @e[type=minecraft:marker,tag=dke.osl.a,limit=1] add dke.osl.nx
execute unless entity @e[type=minecraft:marker,tag=dke.osl.nx,limit=1] run return 0
execute as @e[type=minecraft:marker,tag=dke.osl.nx,limit=1] at @s run function dke:osl/aim
scoreboard players set $ln dke.osl 1
