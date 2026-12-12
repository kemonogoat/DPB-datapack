# ejecutor: jugador cegado por el shulker. La ceguera se da 1 s (minimo de /effect) y se quita a los 10 ticks
scoreboard players remove @s dke.crb 1
execute if score @s dke.crb matches 0 run effect clear @s minecraft:blindness
