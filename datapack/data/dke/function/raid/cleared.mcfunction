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
# Ultimate v157: descanso indefinido: aparece el shulker en el centro; la oleada siguiente empieza al golpearlo o dispararle (fb_tick/fb_hit) / ejecutor: servidor / forzar: function dke:raid/cleared
scoreboard players set $rt dke.raid -2
function dke:raid/fb_spawn
# Ultimate v160: descansos tras las oleadas 1, 2, 3 (sigue el tema 1-3) y 5 (break before final waves, music/rm_rest) / ejecutor: servidor / forzar: function dke:raid/cleared
function dke:music/rm_rest
# v362: descansos largos para que suenen las intros: 3->4 = fade de Set of Fools (max 5 s) + intro de 8 s; 5->6 = intro de 8 s
# v362: oscuridad solo durante el descanso; el efecto se desvanece justo despues de empezar la siguiente oleada
effect give @a[predicate=dke:dragon_lair,gamemode=!spectator] minecraft:darkness 3 0 true
# Ultimate v154: la musica ya no cambia al acabar una oleada (corte directo al empezar la siguiente, raid/next -> music/rm_set) / ejecutor: servidor / forzar: function dke:raid/cleared
# Ultimate v1: descanso de 2 s; al acabar la oleada 3 la musica de Set of Fools se apaga con fade y entra Versus (el cambio 5->6 ya no corta nada)
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.5 1.5
