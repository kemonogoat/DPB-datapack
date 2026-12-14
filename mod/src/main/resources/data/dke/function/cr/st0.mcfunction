# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v221: chispas del mod cada 4 ticks en los 3 s iniciales; ejecutor: blaze/breeze / forzar: Crystal Raid o Chimera
# 3 s iniciales
execute if score @s dke.crw matches 1 run function dke:cr/sh_new
execute if score @s dke.crv matches 0 run execute if score @s dke.crw matches 1 run playsound dke:cr.fire_crystal_charging hostile @a[distance=..80] ~ ~ ~ 1 1
execute if score @s dke.crv matches 1 run execute if score @s dke.crw matches 1 run playsound dke:cr.ice_crystal_charging hostile @a[distance=..80] ~ ~ ~ 1 1
# v281: como un creeper cargado: silbido de mecha al empezar y chispas; explota en el tick 59, justo antes de acabar la invulnerabilidad (60)
execute if score @s dke.crw matches 1 unless entity @s[tag=dke.st] run playsound minecraft:entity.creeper.primed hostile @a[distance=..48] ~ ~ ~ 1.5 1
scoreboard players operation $stk dke.cr = @s dke.crw
scoreboard players operation $stk dke.cr %= $4 dke.cr
execute if score @s dke.crw matches 1..59 if score $stk dke.cr matches 0 run function dke:dv/c {c:"sparks ~ ~0.9 ~ fff2c0 5 0.3 8"}
execute if score @s dke.crw matches 59 unless entity @s[tag=dke.st] run function dke:cr/boom
function dke:cr/sh_track
execute if score @s dke.crw matches 60.. run dpbhook dset invul 0
execute if score @s dke.crw matches 60.. run scoreboard players set @s dke.crs 1
execute if score @s dke.crw matches 60.. run scoreboard players set @s dke.crw 0
