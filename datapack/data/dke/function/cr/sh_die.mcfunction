# explosion falsa (solo particulas y sonido); los disparos pendientes se cancelan, los ya lanzados siguen hasta su alcance.
particle minecraft:explosion_emitter ~ ~0.9 ~
particle minecraft:explosion ~ ~0.9 ~ 0.6 0.6 0.6 0 12 force
particle minecraft:dust{color:[0.6,0.2,0.9],scale:1.5} ~ ~0.9 ~ 0.7 0.7 0.7 0 40 force
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 0.7 1
execute if score @s dke.crv matches 3 run function dke:cr/stop_b
execute if score @s dke.crv matches 4 run function dke:cr/stop_s
execute if score @s dke.crv matches 5 run function dke:cr/stop_g
execute if score @s dke.crv matches 6 run function dke:cr/stop_f
execute if score @s dke.crv matches 7 run function dke:cr/stop_l
execute if score @s dke.crv matches 8 run function dke:cr/stop_n
execute if score @s dke.crv matches 9 run function dke:cr/stop_p
execute if score @s dke.crv matches 10 run function dke:cr/stop_m
kill @e[type=minecraft:item_display,tag=dke.cr.h,distance=..4]
# v260: destruido por el jugador: el dragon espera 10 s para volver a disparar
execute unless entity @s[tag=dke.st] run scoreboard players set $crcd dke.cr 200
kill @s
