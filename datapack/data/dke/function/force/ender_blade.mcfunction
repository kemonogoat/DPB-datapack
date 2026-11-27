# forzar ender_blade
scoreboard players set $gap dke.sq 0
execute as @e[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:ebl/start
