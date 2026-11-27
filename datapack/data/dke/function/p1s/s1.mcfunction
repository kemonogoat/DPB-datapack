# Etapa 1: los cristales atacan (ataques de torre de f1/run con el doble de espera). Paridad para que la recarga de las habilidades propias corra a mitad de velocidad
execute store result score $p1g dke.compat run time query gametime
scoreboard players operation $p1h dke.compat = $p1g dke.compat
scoreboard players operation $p1h dke.compat %= $2 dke.compat
function dke:raid/tick
execute store result score $p1n dke.compat if entity @e[type=minecraft:end_crystal,tag=dke.p1c]
execute if score $p1n dke.compat matches 0 run function dke:p1s/to_s2
