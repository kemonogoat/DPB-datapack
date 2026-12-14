# DPB mod 1.0.69: parte de ENDER FISSION y FURIOUS FISSION (Prime)
scoreboard players add $ffn dke.fi 1
execute as @e[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:fi/start
execute unless score $fa dke.fi matches 1.. run scoreboard players set $ffn dke.fi 0
