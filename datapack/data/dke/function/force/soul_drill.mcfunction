# Ultimate v132: fuerza SOUL DRILL. Ejecutor: cualquiera. Forzar: /function dke:force/soul_drill
scoreboard players set $gap dke.sq 0
execute as @e[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:sd/start
