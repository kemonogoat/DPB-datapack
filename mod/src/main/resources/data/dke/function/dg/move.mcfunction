# DPB mod 1.0.69: parte de DODGE (Prime)
# ejecutor: dragon. Se desplaza 5x su movimiento actual extra (+500 %, velocidad total 6x). Se calcula con scores y un marcador (sin macros).
scoreboard players remove $dgt dke.dg 1
execute unless entity @e[type=minecraft:marker,tag=dke.dg.m,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.dg.m"]}
execute store result score $x dke.dg run data get entity @s Pos[0] 1000
execute store result score $y dke.dg run dpbhook dget y 1000
execute store result score $z dke.dg run data get entity @s Pos[2] 1000
execute store result score $mx dke.dg run data get entity @s Motion[0] 5000
execute store result score $my dke.dg run data get entity @s Motion[1] 5000
execute store result score $mz dke.dg run data get entity @s Motion[2] 5000
scoreboard players operation $x dke.dg += $mx dke.dg
scoreboard players operation $y dke.dg += $my dke.dg
scoreboard players operation $z dke.dg += $mz dke.dg
execute as @e[type=minecraft:marker,tag=dke.dg.m,limit=1] run function dke:dg/set
tp @s @e[type=minecraft:marker,tag=dke.dg.m,limit=1]
particle minecraft:cloud ~ ~ ~ 2 1 2 0.1 6 force @a[distance=..128]
particle minecraft:end_rod ~ ~ ~ 3 1 3 0.1 4 force @a[distance=..128]
