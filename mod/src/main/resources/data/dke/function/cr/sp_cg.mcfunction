# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# ejecutor: marcador de la jaula, en su posicion (global, cada tick). Dura 200 ticks
scoreboard players add @s dke.lst 1
scoreboard players operation $m dke.cr = @s dke.lst
scoreboard players operation $m dke.cr %= $c2 dke.cr
execute if score $m dke.cr matches 0 run function dke:cr/sp_draw
scoreboard players operation $m dke.cr = @s dke.lst
scoreboard players operation $m dke.cr %= $c8 dke.cr
execute if score $m dke.cr matches 0 run function dke:cr/sp_spark
scoreboard players operation $m dke.cr = @s dke.lst
scoreboard players operation $m dke.cr %= $c10 dke.cr
execute if score $m dke.cr matches 0 run function dke:cr/sp_zapall
execute if score @s dke.lst matches 200.. run function dke:cr/sp_cg_end
