# DPB mod 1.0.69: parte de FURIOUS HYPERCHARGE (Prime)
# siguiente ataque de la lista: 1 ender blade, 2 ugly impact, 3 blast, 4 furious virtue-v, 5 ender fission, 6 furious dodge, 7 shocktrain, 8 furious virtue-h
scoreboard players add $hcn dke.hc 1
scoreboard players set $hcd dke.hc 5
execute if score $hcn dke.hc matches 1 as @e[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:ebl/start
execute if score $hcn dke.hc matches 2 as @e[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:ui/start
execute if score $hcn dke.hc matches 3 as @e[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:lzr/start
execute if score $hcn dke.hc matches 4 as @e[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:vrt/start_fv
execute if score $hcn dke.hc matches 5 as @e[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:fi/start
execute if score $hcn dke.hc matches 6 as @e[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:dg/go
execute if score $hcn dke.hc matches 7 as @e[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:sk/start
execute if score $hcn dke.hc matches 8 as @e[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:vrt/start_fh
