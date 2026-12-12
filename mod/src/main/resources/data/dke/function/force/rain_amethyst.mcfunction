# Ultimate v91: forzar RAIN AMETHYST (Prime). Ejecutor: jugador. Forzar: /function dke:force/rain_amethyst
function dke:ra/end
scoreboard players set $gap dke.sq 0
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:ra/start
