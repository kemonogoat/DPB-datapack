# DPB mod 1.0.69: parte de FURIOUS HYPERCHARGE (Prime)
# hook de dke:grid/finished (cayo la ultima cuadricula): dive final
execute unless score $hcb dke.hc matches 2 run return 0
scoreboard players set $hcb dke.hc 3
scoreboard players set $hcff dke.hc 0
scoreboard players set $hcg dke.hc 0
scoreboard players set #hc ender_grid 0
execute as @e[type=minecraft:ghast,tag=dke.hcg] at @s run function dke:gm/die
scoreboard players set $hcdv dke.hc 1
