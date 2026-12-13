# ejecutor: dragon, en su posicion. Si TRU.E empieza un ataque propio (bosstime >= 900) se aborta sin tocar su estado
scoreboard players add $mvt dke.mv 1
execute unless entity @s[scores={trueEnding_bosstime=..899}] run return run function dke:mv/abort
execute unless entity @e[type=minecraft:marker,tag=dke.mvp,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.mvp"]}
# rumbo = hacia donde se movia el dragon (desde la posicion del marcador a la actual), sin depender de la rotacion del modelo
execute if score $mvs dke.mv matches 1 facing entity @e[type=minecraft:marker,tag=dke.mvp,limit=1] feet rotated ~180 0 run function dke:mv/s1
execute if score $mvs dke.mv matches 2 if score $mvk dke.mv matches ..49 facing entity @e[type=minecraft:marker,tag=dke.mvp,limit=1] feet rotated ~180 0 run function dke:mv/s2a
execute if score $mvs dke.mv matches 2 if score $mvk dke.mv matches 50.. run function dke:mv/s2b
execute if score $mvs dke.mv matches 3 facing entity @e[type=minecraft:marker,tag=dke.mvp,limit=1] feet rotated ~180 0 run function dke:mv/s3
execute if score $mvs dke.mv matches 4 facing entity @e[type=minecraft:marker,tag=dke.mvp,limit=1] feet rotated ~180 0 run function dke:mv/s4
