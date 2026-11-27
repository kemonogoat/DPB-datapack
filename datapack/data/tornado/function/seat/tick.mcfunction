# tornado:seat/tick   (as armor_stand tornado_seat, at @s)

# 0) Lanzamiento en curso: sube y se desplaza hacia un lado (seat/rise), aunque el tornado ya no exista
execute if entity @s[tag=tornado_launching] run return run function tornado:seat/rise

# 1) Sin tornado: se suelta al pasajero y el asiento desaparece
execute unless entity @n[type=minecraft:marker,tag=tornado_core] run return run function tornado:seat/release

# 2) Asiento sin pasajero (agacharse, muerte, desconexion)
scoreboard players set #has tornado_t 0
execute on passengers run scoreboard players set #has tornado_t 1
execute if score #has tornado_t matches 0 if score #escape tornado_cfg matches 1 run return run function tornado:seat/release
execute if score #has tornado_t matches 0 run function tornado:seat/remount
scoreboard players set #has tornado_t 0
execute on passengers run scoreboard players set #has tornado_t 1
execute if score #has tornado_t matches 0 run return run kill @s

# 3) Movimiento: espiral hacia el centro y subida
#    Sale cada tick un tp pequeno al ASIENTO (no al jugador): el cliente interpola al vehiculo y se ve fluido.
#    ^izq = giro alrededor del centro, ^arriba = subida, ^adelante = acercarse al centro
scoreboard players add @s tornado_t 1
function tornado:seat/measure
execute facing entity @n[type=minecraft:marker,tag=tornado_core] feet rotated ~ 0 if score #zone tornado_t matches 0 run tp @s ^0.40 ^0.25 ^0.30
execute facing entity @n[type=minecraft:marker,tag=tornado_core] feet rotated ~ 0 if score #zone tornado_t matches 1 run tp @s ^0.40 ^0.25 ^0.12
execute facing entity @n[type=minecraft:marker,tag=tornado_core] feet rotated ~ 0 if score #zone tornado_t matches 2 run tp @s ^0.40 ^0.25 ^

# 4) Visual alrededor del jugador
particle minecraft:cloud ~ ~0.5 ~ 0.25 0.4 0.25 0.02 1 force
particle minecraft:electric_spark ~ ~1 ~ 0.3 0.5 0.3 0.1 1 force
particle minecraft:end_rod ~ ~1 ~ 0.4 0.6 0.4 0.02 1 force

# 5) Lanzamiento tras #launch_ticks ticks en el tornado
execute if score @s tornado_t >= #launch_ticks tornado_cfg run function tornado:seat/launch
