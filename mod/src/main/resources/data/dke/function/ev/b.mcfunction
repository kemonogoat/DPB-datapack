# DPB mod 1.0.69: parte de EVOLVED VORTEX (Prime)
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# ejecutor: beacon, en la posicion y rotacion de su brazo (centro). Se coloca en el centro mirando como el brazo y camina hacia delante el radio ($q bloques + $f decimas), asi orbita alrededor del centro y se aleja a la vez.
tp @s ~ ~ ~ ~ ~
execute if score $q dke.ev matches 1.. at @s run function dke:ev/w1
execute if score $f dke.ev matches 1.. at @s run function dke:ev/w2
# rastro de humo negro
# toque: columna 3x3 -> explosion de creeper de Chaos Prison (f1/hz_hit, cooldown 20 ticks por jugador)
execute at @s run dpbvfx shape smoke 1.2 0 2A2A2A 0,0.5,0,0.25,0.6,0.25,0.01,2
execute at @s run dpbvfx shape smoke 0.6 0 3A3A3A 0,1.5,0,0.25,1,0.25,0.01,3
execute at @s positioned ~-1 0 ~-1 as @a[dx=3,dy=128,dz=3,gamemode=!spectator] at @s run function dke:ev/hit
# Ultimate v116: estela del brazo. Forzar: /function dke:force/evolved_vortex
execute at @s run function dke:ev/b_fx with storage dke:ev fx
