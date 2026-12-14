# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# ejecutor: breeze. Fase del ciclo = (crw-60) % 200; marca cada 10 ticks en 0..99
scoreboard players operation $bgm dke.cr = @s dke.crw
scoreboard players remove $bgm dke.cr 60
scoreboard players operation $bgm dke.cr %= $c200 dke.cr
execute unless score $bgm dke.cr matches 0..99 run return 0
scoreboard players operation $bgm dke.cr %= $c10 dke.cr
execute if score $bgm dke.cr matches 0 run function dke:cr/bg_mark
