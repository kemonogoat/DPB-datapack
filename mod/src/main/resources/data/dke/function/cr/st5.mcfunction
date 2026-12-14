# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# DPB mod 1.0: fire blaze: aura de fuego volumetrica del mod (planos cruzados + brasas) SOLO durante la recarga de 5 s (vida 100) / ejecutor: blaze / forzar: /function dke:force/crystal_raid_mob_v {v:0}
execute if score @s dke.crv matches 0 run execute if score @s dke.crw matches 1 run playsound dke:cr.fire_crystal_charging hostile @a[distance=..80] ~ ~ ~ 1 1
execute if score @s dke.crv matches 0 if score @s dke.crw matches 1 run function dke:dv/c {c:"aura @s flame_aura ffffff 2.4 100"}
execute if score @s dke.crv matches 1 run execute if score @s dke.crw matches 1 run playsound dke:cr.ice_crystal_charging hostile @a[distance=..80] ~ ~ ~ 1 1
execute if score @s dke.crw matches 100.. run dpbhook dset invul 0
execute if score @s dke.crw matches 100.. run function dke:cr/st2
