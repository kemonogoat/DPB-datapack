execute if score @s dke.crv matches 0 run execute if score @s dke.crw matches 1 run playsound dke:cr.fire_crystal_charging hostile @a[distance=..80] ~ ~ ~ 1 1
execute if score @s dke.crv matches 1 run execute if score @s dke.crw matches 1 run playsound dke:cr.ice_crystal_charging hostile @a[distance=..80] ~ ~ ~ 1 1
execute if score @s dke.crw matches 100.. run data modify entity @s Invulnerable set value 0b
execute if score @s dke.crw matches 100.. run function dke:cr/st2
