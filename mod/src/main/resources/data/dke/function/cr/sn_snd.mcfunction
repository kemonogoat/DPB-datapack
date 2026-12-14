# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# un solo sonido de impacto por disparo y jugador
scoreboard players operation @s dke.csl = $hu dke.cr
execute if score $hk dke.cr matches 1 run playsound dke:cr.sonic_impact_1 hostile @a[distance=..48] ~ ~ ~ 1.5 1
execute if score $hk dke.cr matches 2 run playsound dke:cr.sonic_impact_2 hostile @a[distance=..48] ~ ~ ~ 1.5 1
execute if score $hk dke.cr matches 3 run playsound dke:cr.sonic_impact_3 hostile @a[distance=..48] ~ ~ ~ 1.5 1
