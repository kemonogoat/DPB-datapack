# tornado:seat/measure   (as seat, at seat)
# Distancia HORIZONTAL al nucleo (la 3D del selector distance= se contamina con la altura al subir).
# Resultado en #zone (tornado_t):
#   0 = lejos (> 10 bloques)  ->  acercarse rapido
#   1 = medio (5 - 10)      ->  acercarse despacio
#   2 = orbita (<= 5)      ->  solo girar y subir
execute store result score #sx tornado_t run data get entity @s Pos[0] 100
execute store result score #sz tornado_t run data get entity @s Pos[2] 100
execute as @n[type=minecraft:marker,tag=tornado_core] store result score #cx tornado_t run data get entity @s Pos[0] 100
execute as @n[type=minecraft:marker,tag=tornado_core] store result score #cz tornado_t run data get entity @s Pos[2] 100
scoreboard players operation #sx tornado_t -= #cx tornado_t
scoreboard players operation #sz tornado_t -= #cz tornado_t
scoreboard players operation #sx tornado_t *= #sx tornado_t
scoreboard players operation #sz tornado_t *= #sz tornado_t
scoreboard players operation #sx tornado_t += #sz tornado_t

# #sx = distancia^2 en centesimas de bloque al cuadrado: v276 (radio x2): 10 bloques = 1000^2 = 1000000, 5 bloques = 500^2 = 250000
scoreboard players set #zone tornado_t 0
execute if score #sx tornado_t matches ..1000000 run scoreboard players set #zone tornado_t 1
execute if score #sx tornado_t matches ..250000 run scoreboard players set #zone tornado_t 2
