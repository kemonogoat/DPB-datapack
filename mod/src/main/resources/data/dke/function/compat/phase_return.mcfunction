# Como el dragon (tag dke.ret), cada tick despues de TRU.E: vuela hacia el marcador del centro a 1,5 bloques/tick; al llegar (o tras 20 s) empieza la secuencia del huevo
data modify entity @s Invulnerable set value 1b
data modify entity @s DragonPhase set value 10
scoreboard players add @s dke.ret 1
execute unless entity @e[type=minecraft:marker,tag=dke.retm,limit=1] run return run function dke:compat/phase_return_done
execute if score @s dke.ret matches 400.. run return run function dke:compat/phase_return_done
execute if entity @e[type=minecraft:marker,tag=dke.retm,distance=..2.5,limit=1] run return run function dke:compat/phase_return_done
execute facing entity @e[type=minecraft:marker,tag=dke.retm,limit=1] feet run tp @s ^ ^ ^1.5 ~180 ~
