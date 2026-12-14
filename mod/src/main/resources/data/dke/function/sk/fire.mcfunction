# DPB mod 1.0.69: parte de SHOCKTRAIN (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 2EFF9B, blanco -> FF2E92; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# disparo (modo 1): franja de 2 bloques, dano 40 player_attack una vez por jugador por disparo. Global.
# la marca del disparo anterior desaparece ahora
kill @e[type=minecraft:marker,tag=dke.sk.po]
kill @e[type=minecraft:marker,tag=dke.sk.pm]
scoreboard players set $mode dke.sk 1
scoreboard players set $sn dke.sk 0
scoreboard players set $past dke.sk 0
scoreboard players set $sx dke.sk 0
scoreboard players operation $ext dke.sk = $skr dke.sk
scoreboard players operation $ext dke.sk *= $10 dke.sk
scoreboard players operation $pext dke.sk = $ext dke.sk
tag @a remove dke.sk.hit
# sonido de disparo del Ghastmine (solo el disparo, no el de carga)
execute store result score $sks dke.sk run random value 1..3
execute at @e[type=minecraft:marker,tag=dke.sk.o,limit=1] if score $sks dke.sk matches 1 run playsound dke:ghastmine.explosion_1 hostile @a[distance=..128] ~ ~ ~ 6 1
execute at @e[type=minecraft:marker,tag=dke.sk.o,limit=1] if score $sks dke.sk matches 2 run playsound dke:ghastmine.explosion_2 hostile @a[distance=..128] ~ ~ ~ 6 1
execute at @e[type=minecraft:marker,tag=dke.sk.o,limit=1] if score $sks dke.sk matches 3 run playsound dke:ghastmine.explosion_3 hostile @a[distance=..128] ~ ~ ~ 6 1
execute at @e[type=minecraft:marker,tag=dke.sk.o,limit=1] run dpbvfx puff flash ~ ~ ~ 0 0 0 0 1 1 FF77B8
tag @e[type=minecraft:marker,tag=dke.sk.m] add dke.sk.rm
execute at @e[type=minecraft:marker,tag=dke.sk.o,limit=1] facing entity @e[type=minecraft:marker,tag=dke.sk.m,limit=1] feet run function dke:sk/ray
tag @e[type=minecraft:marker,tag=dke.sk.m] remove dke.sk.rm
tag @a remove dke.sk.hit
# el origen y la marca de este disparo quedan visibles hasta el siguiente disparo (po / pm)
tag @e[type=minecraft:marker,tag=dke.sk.o] add dke.sk.po
tag @e[type=minecraft:marker,tag=dke.sk.o] remove dke.sk.o
tag @e[type=minecraft:marker,tag=dke.sk.m] add dke.sk.pm
tag @e[type=minecraft:marker,tag=dke.sk.m] remove dke.sk.m
# el punto donde se detuvo la franja es el nuevo origen
tag @e[type=minecraft:marker,tag=dke.sk.e] add dke.sk.o
tag @e[type=minecraft:marker,tag=dke.sk.e] remove dke.sk.e
scoreboard players add $skr dke.sk 1
scoreboard players set $skc dke.sk 0
# a partir del 2.o disparo: marca 0,1 s + espera 1 s
scoreboard players set $skm dke.sk 2
scoreboard players set $skf dke.sk 22
execute if score $skr dke.sk matches ..5 run function dke:sk/mark
