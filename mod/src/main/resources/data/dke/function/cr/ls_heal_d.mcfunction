# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v221: explosion y anillo rojos del mod; ejecutor: dragon curado / forzar: Crystal Raid o Chimera
execute store result score $dh dke.cr run dpbhook dget health 1
scoreboard players operation $dh dke.cr += $lsh dke.cr
execute store result score $dm dke.cr run attribute @s minecraft:generic.max_health get 1
execute if score $dh dke.cr > $dm dke.cr run scoreboard players operation $dh dke.cr = $dm dke.cr
execute store result entity @s Health float 1 run scoreboard players get $dh dke.cr
function dke:dv/c {c:"burst ~ ~2 ~ ff1a1a 3"}
function dke:dv/c {c:"ring ~ ~0.3 ~ ff1a1a 6 16"}
