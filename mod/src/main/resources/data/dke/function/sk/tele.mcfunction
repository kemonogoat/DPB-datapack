# DPB mod 1.0.69: parte de SHOCKTRAIN (Prime)
# aviso: misma franja que el disparo pero solo bordes blancos (modo 0)
scoreboard players set $mode dke.sk 0
scoreboard players set $sn dke.sk 0
scoreboard players set $past dke.sk 0
scoreboard players set $sx dke.sk 0
scoreboard players operation $ext dke.sk = $skr dke.sk
scoreboard players operation $ext dke.sk *= $10 dke.sk
tag @e[type=minecraft:marker,tag=dke.sk.m] add dke.sk.rm
execute at @e[type=minecraft:marker,tag=dke.sk.o,limit=1] facing entity @e[type=minecraft:marker,tag=dke.sk.m,limit=1] feet run function dke:sk/ray
kill @e[type=minecraft:marker,tag=dke.sk.e]
tag @e[type=minecraft:marker,tag=dke.sk.m] remove dke.sk.rm
execute at @e[type=minecraft:marker,tag=dke.sk.m,limit=1] run function dke:sk/ring
