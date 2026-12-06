# Ultimate v235: el aura ya no dura solo la recarga: sigue durante toda la ronda de disparos (vida 1200; la nueva recarga la renueva y cr/sh_shoot la apaga tras el ultimo disparo) / ejecutor: blaze / forzar: /function dke:force/crystal_raid_mob_v {v:0}
# Ultimate v234: fire blaze: aura de fuego del mod (flame_aura, sin pixelar) durante la recarga de 5 s / ejecutor: blaze / forzar: /function dke:force/crystal_raid_mob_v {v:0}
execute if score @s dke.crv matches 0 run execute if score @s dke.crw matches 1 run playsound dke:cr.fire_crystal_charging hostile @a[distance=..80] ~ ~ ~ 1 1
execute if score @s dke.crv matches 0 if score @s dke.crw matches 1 run function dke:dv/c {c:"aura @s flame_aura ffffff 2.4 1200"}
execute if score @s dke.crv matches 1 run execute if score @s dke.crw matches 1 run playsound dke:cr.ice_crystal_charging hostile @a[distance=..80] ~ ~ ~ 1 1
execute if score @s dke.crw matches 100.. run data modify entity @s Invulnerable set value 0b
execute if score @s dke.crw matches 100.. run function dke:cr/st2
