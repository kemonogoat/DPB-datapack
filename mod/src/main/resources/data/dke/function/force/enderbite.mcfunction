# DPB mod 1.0: ENDERBITE: forzar el mordisco / ejecutor: cualquiera / forzar: /function dke:force/enderbite
scoreboard players set $gap dke.sq 0
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:ebt/start
