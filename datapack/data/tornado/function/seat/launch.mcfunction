# tornado:seat/launch   (as seat, at seat)
# Empieza el lanzamiento: direccion horizontal ALEATORIA (rotacion del asiento) y sube con seat/rise
tag @s add tornado_launching
scoreboard players set @s tornado_t 0
execute store result entity @s Rotation[0] float 1 run random value -180..180
execute on passengers run function tornado:seat/launch_player
