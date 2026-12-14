# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# Ultimate v152: el dragon lanza el hacha desde su posicion (sin dragon: desde ~12 ~22 ~) hacia el objetivo C; vuela en arco 40 ticks girando (ebl/ath_one) y en 160 la borra axe_hit. Ejecutor: marcador C (fijo desde $t 120). Forzar: /function dke:force/ender_blade
tag @s add dke.ebl.tg
execute if entity @n[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon] at @n[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon] positioned ~ ~2 ~ run function dke:ebl/axe_t
execute unless entity @n[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon] positioned ~12 ~22 ~ run function dke:ebl/axe_t
tag @s remove dke.ebl.tg
