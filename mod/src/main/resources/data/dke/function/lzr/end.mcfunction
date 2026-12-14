# DPB mod 1.0.69: parte de BLAST y FURIOUS BLAST (Prime)
# Ultimate v100: borra el origen de la estela (dke.lzr.org). Ejecutor: global. Forzar: /function dke:force/blast
kill @e[type=minecraft:marker,tag=dke.lzr.org]
stopsound @a hostile dke:blast.charge
kill @e[type=minecraft:marker,tag=dke.lzr.zone]
kill @e[type=minecraft:creeper,tag=dke.lzr.cre]
execute as @e[type=minecraft:ender_dragon,tag=dke.lzr.mark] run tag @s remove trueEnding_inattack
tag @e[type=minecraft:ender_dragon,tag=dke.lzr.mark] remove dke.lzr.mark
scoreboard players set $act dke.lzr 0
scoreboard players set $t dke.lzr 0
scoreboard players set $rep dke.lzr 0
# Ultimate v129: fin de FURIOUS BLAST (el suelo y las minas siguen solos). Forzar: /function dke:force/furious_blast
scoreboard players set $fur dke.lzr 0
scoreboard players set $cd dke.lzr 20
