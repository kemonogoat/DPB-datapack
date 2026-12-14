# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# ejecutor: mina (global, cada tick). Se arma a los 40 ticks (2 s); si el jugador la toca explotan todas las minas existentes. Si es huerfana (el blaze acabo) caduca a los 30 s sin explotar
scoreboard players add @s dke.lst 1
execute if entity @s[tag=dke.cr.mo] run scoreboard players remove @s dke.lsh 1
execute if entity @s[tag=dke.cr.mo] if score @s dke.lsh matches ..0 run return run function dke:cr/mn_gone
execute if score @s dke.lst matches 40 run function dke:cr/mn_arm
execute if score @s dke.lst matches 40.. positioned ~-1.1 ~-0.3 ~-1.1 if entity @a[gamemode=!spectator,dx=2.2,dy=2.5,dz=2.2,limit=1] run function dke:cr/mn_trig
