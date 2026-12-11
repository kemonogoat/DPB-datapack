# DPB mod 1.0.16: MEGADIVE: forzar el picado vertical / ejecutor: cualquiera / forzar: /function dke:force/megadive
scoreboard players set $gap dke.sq 0
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:mgd/start
