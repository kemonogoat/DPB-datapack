# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
scoreboard players remove @s dke.cbt 1
execute if score @s dke.cbt matches ..0 run return run scoreboard players set @s dke.cbc 0
title @s actionbar [{"text":"Carga ","color":"gold"},{"score":{"name":"@s","objective":"dke.cbc"},"color":"red"},{"text":"/100","color":"gold"}]
