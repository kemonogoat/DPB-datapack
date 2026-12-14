# DPB mod 1.0.69: parte de GOLDEN SPEAR (Prime)
# Global, cada tick (desde dke:p2/tick). GOLDEN SPEAR: lanzas en espera (dke.gsp.w) y clavadas (dke.gsp.s)
scoreboard players add $t dke.gsp 1
execute unless entity @e[type=minecraft:marker,tag=dke.gsp,limit=1] run return 0
scoreboard players operation $m2 dke.gsp = $t dke.gsp
scoreboard players operation $m2 dke.gsp %= $2 dke.gsp
scoreboard players operation $m8 dke.gsp = $t dke.gsp
scoreboard players operation $m8 dke.gsp %= $8 dke.gsp
execute as @e[type=minecraft:marker,tag=dke.gsp.w] at @s run function dke:gsp/hover
execute if score $m8 dke.gsp matches 0 as @e[type=minecraft:marker,tag=dke.gsp.s] at @s run function dke:gsp/stuck
