# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# ejecutor: jugador cegado por el shulker. La ceguera se da 1 s (minimo de /effect) y se quita a los 10 ticks
scoreboard players remove @s dke.crb 1
execute if score @s dke.crb matches 0 run effect clear @s minecraft:blindness
