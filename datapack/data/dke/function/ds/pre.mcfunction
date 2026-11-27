# DEATHSTRIKE: aviso de 4 s con el kanji 死 en particulas rojas sobre el dragon (una sola vez por DEATHSTRIKE); al acabar arranca ds/start. Ejecutor: global.
scoreboard players set $dsp dke.sq 80
kill @e[type=minecraft:marker,tag=dke.ds.kj]
tag @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3},limit=1] add dke.ds.pm
execute as @e[type=minecraft:ender_dragon,tag=dke.ds.pm,limit=1] at @s run function dke:ds/pre_mk
