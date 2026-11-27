# tornado:player/free   (as player)
# Deja de estar capturado: se baja, pierde la marca y gana 4 s de inmunidad (80 ticks)
ride @s dismount
tag @s remove tornado_caught
scoreboard players reset @s tornado_id
scoreboard players set @s tornado_imm 80
execute if score #slow_fall tornado_cfg matches 1 run effect give @s minecraft:slow_falling 30 0 true

# Deja de estar dentro del tornado: fuera el wither
effect clear @s minecraft:wither
