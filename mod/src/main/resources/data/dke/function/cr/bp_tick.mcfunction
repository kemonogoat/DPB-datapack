# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v221: pulso cian del mod en los fragmentos sonic; ejecutor: proyectil / forzar: Crystal Raid o Chimera
# ejecutor: proyectil (item_display dke.cr.pj), en su posicion. Velocidad v_n=(v_(n-1)+A)*0.95 (x10000): blast A=0.1625 (+30 % en v36, +25 % en v33), sonic A=0.1. Subpasos: 4 (<=0.5 bloques cada uno)
scoreboard players add @s dke.cpa 1
execute if score @s dke.cpt matches 3 run scoreboard players add @s dke.cpv 1625
execute if score @s dke.cpt matches 4 run scoreboard players add @s dke.cpv 1000
scoreboard players operation @s dke.cpv *= $c95 dke.cr
scoreboard players operation @s dke.cpv /= $c100 dke.cr
scoreboard players operation $bpd dke.cr = @s dke.cpv
execute if score @s dke.cpt matches 3 run scoreboard players operation $bpd dke.cr /= $4 dke.cr
execute if score @s dke.cpt matches 4 run scoreboard players operation $bpd dke.cr /= $4 dke.cr
execute store result storage dke:cr d double 0.0001 run scoreboard players get $bpd dke.cr
function dke:cr/bp_sub with storage dke:cr
function dke:cr/bp_sub with storage dke:cr
function dke:cr/bp_sub with storage dke:cr
function dke:cr/bp_sub with storage dke:cr
scoreboard players operation $bpm dke.cr = @s dke.cpa
scoreboard players operation $bpm dke.cr %= $c20 dke.cr
execute if score @s dke.cpt matches 4 if score $bpm dke.cr matches 0 at @s run function dke:dv/c {c:"flash ~ ~ ~ 4ff0e0 1.4 6"}
execute if score @s dke.cpd matches 1 run return run kill @s
execute if score @s dke.cpt matches 3 if score @s dke.cpa matches 80.. run kill @s
execute if score @s dke.cpt matches 4 if score @s dke.cpa matches 160.. run kill @s
