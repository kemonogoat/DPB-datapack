# Ultimate v89: forzar METEOR BURST (Prime). Ejecutor: jugador. Forzar: /function dke:force/meteor_burst
function dke:mb/end
scoreboard players set $gap dke.sq 0
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:mb/start
