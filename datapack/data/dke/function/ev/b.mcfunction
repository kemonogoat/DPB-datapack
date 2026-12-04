# ejecutor: beacon, en la posicion y rotacion de su brazo (centro). Se coloca en el centro mirando como el brazo y camina hacia delante el radio ($q bloques + $f decimas), asi orbita alrededor del centro y se aleja a la vez.
tp @s ~ ~ ~ ~ ~
execute if score $q dke.ev matches 1.. at @s run function dke:ev/w1
execute if score $f dke.ev matches 1.. at @s run function dke:ev/w2
# rastro de humo negro
execute at @s run particle minecraft:large_smoke ~ ~0.5 ~ 0.25 0.6 0.25 0.01 2 force
execute at @s run particle minecraft:smoke ~ ~1.5 ~ 0.25 1 0.25 0.01 3 force
# toque: columna 3x3 -> explosion de creeper de Chaos Prison (f1/hz_hit, cooldown 20 ticks por jugador)
execute at @s positioned ~-1 0 ~-1 as @a[dx=3,dy=128,dz=3,gamemode=!spectator] at @s run function dke:ev/hit
# Ultimate v116: estela del brazo. Forzar: /function dke:force/evolved_vortex
execute at @s run function dke:ev/b_fx with storage dke:ev fx
