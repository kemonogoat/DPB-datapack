# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# cuenta pasos de 0,5 hasta quedar a <= 0,6 del marcador del jugador (max 250)
scoreboard players add $n dke.cr 1
execute if entity @e[type=minecraft:marker,tag=dke.cr.t,distance=..0.6,limit=1] run return 0
execute if score $n dke.cr matches ..250 positioned ^ ^ ^0.5 run function dke:cr/ib_len
