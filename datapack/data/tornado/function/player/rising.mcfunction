# tornado:player/rising   (as player con tag tornado_rising, at player, cada tick)
# Sube con levitacion. Al cumplirse #launch_up ticks se corta (peak).
scoreboard players add @s tornado_t 1
# inmunidad continua mientras esta en el aire: no lo vuelve a atrapar el tornado hasta 4 s despues de aterrizar
scoreboard players set @s tornado_imm 80
particle minecraft:cloud ~ ~ ~ 0.3 0.3 0.3 0.05 1 force
particle minecraft:large_smoke ~ ~ ~ 0.2 0.2 0.2 0.02 1 force
# por si se instalo sin /reload y falta la configuracion: valor por defecto (evita levitar para siempre)
execute unless score #launch_up tornado_cfg matches -2147483648.. run scoreboard players set #launch_up tornado_cfg 40
execute if score @s tornado_t >= #launch_up tornado_cfg run function tornado:player/peak
# seguridad: maximo 5 s de levitacion pase lo que pase
execute if score @s tornado_t matches 100.. run function tornado:player/peak
