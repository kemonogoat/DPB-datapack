# forzar TRIPLE DIVE + SUPER DIVE (un solo ataque)
scoreboard players set $gap dke.sq 0
execute as @e[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p2/dsd_start
