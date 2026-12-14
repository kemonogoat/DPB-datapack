# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v221: pulso rojo del mod cada 4 ticks; ejecutor: blaze LIFE STEAL / forzar: Crystal Raid o Chimera
execute store result score @s dke.crh run dpbhook dget health 1
execute if score @s dke.crh matches ..999 run return run function dke:cr/sh_die
scoreboard players add @s dke.crw 1
scoreboard players operation $lsk dke.cr = @s dke.crw
scoreboard players operation $lsk dke.cr %= $4 dke.cr
execute if score @s dke.crw matches 1..199 if score $lsk dke.cr matches 0 run function dke:dv/c {c:"flash ~ ~1 ~ ff1a1a 2.6 6"}
execute if score @s dke.crw matches 200.. run function dke:cr/ls_heal
