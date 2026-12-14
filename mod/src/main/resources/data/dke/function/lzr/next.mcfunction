# DPB mod 1.0.69: parte de BLAST y FURIOUS BLAST (Prime)
# Ultimate v100: borra el origen de la estela (dke.lzr.org). Ejecutor: global. Forzar: /function dke:force/blast
kill @e[type=minecraft:marker,tag=dke.lzr.org]
# v72: siguiente ronda (t=50 de la anterior): zona nueva sobre el jugador mas cercano; si no hay jugador, fin.
function dke:lzr/zone
execute unless entity @e[type=minecraft:marker,tag=dke.lzr.zone,limit=1] run return run function dke:lzr/end
scoreboard players add $rep dke.lzr 1
scoreboard players set $t dke.lzr 0
execute if predicate dke:chance40 run playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.1 1.2
