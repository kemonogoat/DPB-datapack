# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v221: explosion morada del mod; ejecutor: blaze/breeze / forzar: Crystal Raid o Chimera
# explosion falsa (solo particulas y sonido); los disparos pendientes se cancelan, los ya lanzados siguen hasta su alcance.
function dke:dv/c {c:"burst ~ ~0.9 ~ 9933e6 3.5"}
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
