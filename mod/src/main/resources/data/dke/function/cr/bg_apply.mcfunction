# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# ejecutor: jugador objetivo (posicion de contexto = breeze). $bgv = 1 si hay linea de vision
execute if score $bgv dke.cr matches 0 run return run function dke:cr/bg_reset
scoreboard players add @s dke.cgc 1
scoreboard players operation $bgc dke.cr = @s dke.cgc
execute if score $bgc dke.cr matches 1 run playsound minecraft:entity.guardian.attack hostile @a[distance=..64] ~ ~ ~ 1.5 0.50
execute if score $bgc dke.cr matches 2 run playsound minecraft:entity.guardian.attack hostile @a[distance=..64] ~ ~ ~ 1.5 0.65
execute if score $bgc dke.cr matches 3 run playsound minecraft:entity.guardian.attack hostile @a[distance=..64] ~ ~ ~ 1.5 0.80
execute if score $bgc dke.cr matches 4 run playsound minecraft:entity.guardian.attack hostile @a[distance=..64] ~ ~ ~ 1.5 0.95
execute if score $bgc dke.cr matches 5 run playsound minecraft:entity.guardian.attack hostile @a[distance=..64] ~ ~ ~ 1.5 1.10
execute if score $bgc dke.cr matches 6 run playsound minecraft:entity.guardian.attack hostile @a[distance=..64] ~ ~ ~ 1.5 1.25
execute if score $bgc dke.cr matches 7 run playsound minecraft:entity.guardian.attack hostile @a[distance=..64] ~ ~ ~ 1.5 1.40
execute if score $bgc dke.cr matches 8 run playsound minecraft:entity.guardian.attack hostile @a[distance=..64] ~ ~ ~ 1.5 1.55
execute if score $bgc dke.cr matches 9 run playsound minecraft:entity.guardian.attack hostile @a[distance=..64] ~ ~ ~ 1.5 1.70
execute if score $bgc dke.cr matches 10 run playsound minecraft:entity.guardian.attack hostile @a[distance=..64] ~ ~ ~ 1.5 1.85
execute if score @s dke.cgc matches 10.. run function dke:cr/bg_fire
