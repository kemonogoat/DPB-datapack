# DPB mod 1.0.8: forzar AGUJERO NEGRO (antes tornado; mismo ataque: dke:trn/start -> tornado:* -> /dpbhook blackhole)
scoreboard players set $gap dke.sq 0
execute as @e[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:trn/start
