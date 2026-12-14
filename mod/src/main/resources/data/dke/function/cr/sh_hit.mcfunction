# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ejecutor: blaze/breeze golpeado (solo llega aqui cuando es vulnerable). Cuenta el golpe y restaura la vida; al 2.o golpe se destruye
scoreboard players add @s dke.crhit 1
data modify entity @s Health set value 1000f
execute if score @s dke.crhit matches 2.. run return run function dke:cr/sh_die
execute if score @s dke.crv matches 0 run playsound minecraft:entity.blaze.hurt hostile @a[distance=..48] ~ ~ ~ 1 1
execute if score @s dke.crv matches 1 run playsound minecraft:entity.breeze.hurt hostile @a[distance=..48] ~ ~ ~ 1 1
execute if score @s dke.crv matches 3 run playsound minecraft:entity.blaze.hurt hostile @a[distance=..48] ~ ~ ~ 1 1
execute if score @s dke.crv matches 4 run playsound minecraft:entity.breeze.hurt hostile @a[distance=..48] ~ ~ ~ 1 1
execute if score @s dke.crv matches 9 run playsound minecraft:entity.breeze.hurt hostile @a[distance=..48] ~ ~ ~ 1 1
execute if score @s dke.crv matches 10 run playsound minecraft:entity.blaze.hurt hostile @a[distance=..48] ~ ~ ~ 1 1
execute if score @s dke.crv matches 8 run playsound minecraft:entity.breeze.hurt hostile @a[distance=..48] ~ ~ ~ 1 1
execute if score @s dke.crv matches 5 run playsound minecraft:entity.guardian.hurt hostile @a[distance=..48] ~ ~ ~ 1 1
