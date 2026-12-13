# Ultimate v123: ademas pone $p2off = 1 (tambien fuera de Prime). Antes v117: con MODO TEST: el dragon que no esta atacando no lanza las bolas de TRU.E (bosstime 0..218 pasa a 219, reposo). Ejecutor: global (desde compat/phase_tick). Activar: /function dke:test/on (o test/toggle), quitar: /function dke:test/off
execute as @e[type=minecraft:ender_dragon,tag=!trueEnding_inattack,scores={trueEnding_bosstime=0..218}] run scoreboard players set @s trueEnding_bosstime 219
scoreboard players set $p2off dke.compat 1
