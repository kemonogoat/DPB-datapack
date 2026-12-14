# DPB mod 1.0.69: parte de GHASTMINE (Prime)
# explosion (origen del laser) segun el ghast; la carga ya termino
execute if score @s dke.gmi matches 1 run playsound dke:ghastmine.explosion_1 hostile @a[distance=..128] ~ ~ ~ 6 1
execute if score @s dke.gmi matches 2 run playsound dke:ghastmine.explosion_2 hostile @a[distance=..128] ~ ~ ~ 6 1
execute if score @s dke.gmi matches 3 run playsound dke:ghastmine.explosion_3 hostile @a[distance=..128] ~ ~ ~ 6 1
execute if score @s dke.gmi matches 1 run scoreboard players set $gc1 dke.gm 0
execute if score @s dke.gmi matches 2 run scoreboard players set $gc2 dke.gm 0
execute if score @s dke.gmi matches 3 run scoreboard players set $gc3 dke.gm 0
