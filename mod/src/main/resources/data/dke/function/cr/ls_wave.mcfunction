# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# DPB mod 1.0.5: dibuja el corazon (y sus chispas) desplazado en vertical segun la fase (dke.lst % 8): onda que sube y baja de 0,6 bloques / ejecutor: marcador viajero dke.ls.p / forzar: /function dke:force/crystal_raid_mob_v {v:7}
scoreboard players operation $lw dke.cr = @s dke.lst
scoreboard players operation $lw dke.cr %= $8 dke.cr
execute if score $lw dke.cr matches 0 positioned ~ ~0 ~ run function dke:dv/c {c:"sprite ~ ~ ~ ls_heart ff3355 1 0.85 0.5 7 face"}
execute if score $lw dke.cr matches 0 if predicate dke:chance40 positioned ~ ~0 ~ run function dke:dv/c {c:"sparks ~ ~ ~ ff6680 2 0.08 10"}
execute if score $lw dke.cr matches 1 positioned ~ ~0.42 ~ run function dke:dv/c {c:"sprite ~ ~ ~ ls_heart ff3355 1 0.85 0.5 7 face"}
execute if score $lw dke.cr matches 1 if predicate dke:chance40 positioned ~ ~0.42 ~ run function dke:dv/c {c:"sparks ~ ~ ~ ff6680 2 0.08 10"}
execute if score $lw dke.cr matches 2 positioned ~ ~0.6 ~ run function dke:dv/c {c:"sprite ~ ~ ~ ls_heart ff3355 1 0.85 0.5 7 face"}
execute if score $lw dke.cr matches 2 if predicate dke:chance40 positioned ~ ~0.6 ~ run function dke:dv/c {c:"sparks ~ ~ ~ ff6680 2 0.08 10"}
execute if score $lw dke.cr matches 3 positioned ~ ~0.42 ~ run function dke:dv/c {c:"sprite ~ ~ ~ ls_heart ff3355 1 0.85 0.5 7 face"}
execute if score $lw dke.cr matches 3 if predicate dke:chance40 positioned ~ ~0.42 ~ run function dke:dv/c {c:"sparks ~ ~ ~ ff6680 2 0.08 10"}
execute if score $lw dke.cr matches 4 positioned ~ ~0 ~ run function dke:dv/c {c:"sprite ~ ~ ~ ls_heart ff3355 1 0.85 0.5 7 face"}
execute if score $lw dke.cr matches 4 if predicate dke:chance40 positioned ~ ~0 ~ run function dke:dv/c {c:"sparks ~ ~ ~ ff6680 2 0.08 10"}
execute if score $lw dke.cr matches 5 positioned ~ ~-0.42 ~ run function dke:dv/c {c:"sprite ~ ~ ~ ls_heart ff3355 1 0.85 0.5 7 face"}
execute if score $lw dke.cr matches 5 if predicate dke:chance40 positioned ~ ~-0.42 ~ run function dke:dv/c {c:"sparks ~ ~ ~ ff6680 2 0.08 10"}
execute if score $lw dke.cr matches 6 positioned ~ ~-0.6 ~ run function dke:dv/c {c:"sprite ~ ~ ~ ls_heart ff3355 1 0.85 0.5 7 face"}
execute if score $lw dke.cr matches 6 if predicate dke:chance40 positioned ~ ~-0.6 ~ run function dke:dv/c {c:"sparks ~ ~ ~ ff6680 2 0.08 10"}
execute if score $lw dke.cr matches 7 positioned ~ ~-0.42 ~ run function dke:dv/c {c:"sprite ~ ~ ~ ls_heart ff3355 1 0.85 0.5 7 face"}
execute if score $lw dke.cr matches 7 if predicate dke:chance40 positioned ~ ~-0.42 ~ run function dke:dv/c {c:"sparks ~ ~ ~ ff6680 2 0.08 10"}
