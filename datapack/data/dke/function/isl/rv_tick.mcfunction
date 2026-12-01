# Ultimate v172: RIO: cada tick mientras se dibuja el rio: 25 pasos; al llegar a 600 (300 bloques) termina / ejecutor: servidor (isl/run) / forzar: function dke:isl/river_new
execute if score $rvw dke.isl matches 1.. run return run scoreboard players remove $rvw dke.isl 1
scoreboard players set #n dke.isl 25
execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.isl.rvc,limit=1] run function dke:isl/rv_loop
execute unless entity @e[type=minecraft:marker,tag=dke.isl.rvc,limit=1] run scoreboard players set $rvs dke.isl 600
execute if score $rvs dke.isl matches 600.. run function dke:isl/rv_end
