# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
scoreboard players remove @s dke.cst 1
execute if score @s dke.cst matches ..0 run return run scoreboard players set @s dke.csn 0
title @s actionbar [{"text":"Impactos ","color":"green"},{"score":{"name":"@s","objective":"dke.csn"},"color":"aqua"},{"text":"/3","color":"green"}]
