# tornado:player/peak   (as player, at player) Punto mas alto: se quita la levitacion y empieza la caida
effect clear @s minecraft:levitation
tag @s remove tornado_rising
tag @s add tornado_falling
scoreboard players set @s tornado_t 0
execute if score #safe_launch tornado_cfg matches 1 run effect give @s minecraft:slow_falling 30 0 true
playsound minecraft:entity.wind_charge.wind_burst player @a ~ ~ ~ 2.1 0.8
particle minecraft:gust_emitter_large ~ ~ ~ 0 0 0 0 1 force
particle minecraft:witch ~ ~1 ~ 0.5 0.5 0.5 0.1 4 force
