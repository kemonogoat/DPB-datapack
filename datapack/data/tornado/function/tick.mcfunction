# tornado:tick  (cada tick, via #minecraft:tick)

# Inmunidad tras ser soltado: cuenta atras
scoreboard players remove @a[scores={tornado_imm=1..}] tornado_imm 1

# Tornados activos (primero, para que capturen y los asientos se muevan en el mismo tick)
execute as @e[type=minecraft:marker,tag=tornado_core] at @s run function tornado:core/tick

# Asientos: mueven al jugador capturado
execute as @e[type=minecraft:armor_stand,tag=tornado_seat] at @s run function tornado:seat/tick

# Limpieza: jugadores marcados como capturados sin asiento
execute as @a[tag=tornado_caught] run function tornado:player/check

# Lanzados: cortan la levitacion en el punto mas alto y luego caen con fuerza hasta aterrizar
execute as @a[tag=tornado_rising] at @s run function tornado:player/rising
execute as @a[tag=tornado_falling] at @s run function tornado:player/falling
