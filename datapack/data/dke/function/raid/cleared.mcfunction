# Oleada superada: siguiente (10 s) o victoria
# v273: aviso de oleada terminada (oleada 1/7 ... 7/7)
tellraw @a[predicate=dke:dragon_lair] [{"text":"Oleada ","color":"gold","bold":true},{"score":{"name":"$rw","objective":"dke.raid"}},{"text":"/7 superada","color":"gold","bold":true}]
execute if score $rw dke.raid matches ..6 run title @a[predicate=dke:dragon_lair] times 5 40 10
execute if score $rw dke.raid matches ..6 run title @a[predicate=dke:dragon_lair] subtitle {"text":"superada","color":"gray"}
execute if score $rw dke.raid matches ..6 run title @a[predicate=dke:dragon_lair] title [{"text":"Oleada ","color":"gold"},{"score":{"name":"$rw","objective":"dke.raid"}},{"text":"/7","color":"gold"}]
execute if score $rw dke.raid matches 7.. run return run function dke:raid/victory
# Ultimate v160: sin descanso tras las oleadas 4 y 6: la 5 y la 7 empiezan en el tick siguiente ($rt 1); la musica sigue sin cortarse / ejecutor: servidor (raid/run) / forzar: function dke:raid/cleared
# Ultimate v172: sin descanso tras las oleadas 1, 2, 3, 4 y 6 (la siguiente empieza en el tick siguiente); solo queda el descanso tras la 5 (break) / ejecutor: servidor (raid/run) / forzar: function dke:raid/cleared
# Ultimate v173: descanso solo tras la 3 (da paso a la 4) y tras la 5 (da paso a la 6); tras la 1, 2, 4 y 6 la siguiente empieza en el tick siguiente / ejecutor: servidor (raid/run) / forzar: function dke:raid/cleared
execute if score $rw dke.raid matches 1..2 run return run scoreboard players set $rt dke.raid 1
execute if score $rw dke.raid matches 4 run return run scoreboard players set $rt dke.raid 1
execute if score $rw dke.raid matches 6 run return run scoreboard players set $rt dke.raid 1
# DPB mod 1.0: descanso tras la 3 y la 5: 15 s de espera (sin ojo) y la siguiente oleada empieza sola; tras la 3 el tema 1-3 se apaga con fade (5 s), tras la 5 sigue el break / ejecutor: servidor (raid/run) / forzar: function dke:raid/cleared
scoreboard players set $rt dke.raid 300
scoreboard players set $rr dke.raid 1
execute if score $rw dke.raid matches 3 run scoreboard players set $pmn dke.compat 0
execute if score $rw dke.raid matches 3 in minecraft:the_end run dpbvfx musicfade music.sof_r13 100
function dke:music/rm_rest
title @a[predicate=dke:dragon_lair] times 5 40 10
title @a[predicate=dke:dragon_lair] subtitle {"text":"siguiente oleada en 15 s","color":"gray"}
title @a[predicate=dke:dragon_lair] title {"text":"Descanso","color":"light_purple"}
effect give @a[predicate=dke:dragon_lair,gamemode=!spectator] minecraft:darkness 3 0 true
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.5 1.5
