# Ultimate v175: reloj de disparo extra: ghast 1 bola de fuego cada 60 ticks (como el suyo); blaze rafaga de 3 cada 100 ticks (ticks 50/56/62); solo con un jugador a <=64 bloques / ejecutor: ghast o blaze de la raid / forzar: automatico
scoreboard players add @s dke.rfs 1
execute if entity @s[type=minecraft:ghast] if score @s dke.rfs matches 60.. run function dke:raid/hs_g
execute if entity @s[type=minecraft:blaze] if score @s dke.rfs matches 50 run function dke:raid/hs_b
execute if entity @s[type=minecraft:blaze] if score @s dke.rfs matches 56 run function dke:raid/hs_b
execute if entity @s[type=minecraft:blaze] if score @s dke.rfs matches 62 run function dke:raid/hs_b
execute if entity @s[type=minecraft:blaze] if score @s dke.rfs matches 100.. run scoreboard players set @s dke.rfs 0
