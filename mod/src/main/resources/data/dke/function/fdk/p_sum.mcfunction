# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# DPB mod 1.0.16: sin llamas vanilla: el fuego del borde lo dibuja el mod (SPIN, disco) / ejecutor: igual que antes / forzar: /function dke:force/furious_disk
# Ultimate v207: invocacion: crecen en t2 y bajan 0.8/tick a su punto; cuando han llegado los 3, fdk/sum_done / ejecutor: global (fdk/tick) / forzar: /function dke:force/furious_disk
execute if score $t dke.fdk matches 2 run function dke:fdk/grow
execute at @e[type=minecraft:marker,tag=dke.fdk.c] run particle minecraft:dragon_breath ~ ~0.3 ~ 2 0.2 2 0.02 4 force @a[distance=..128]
execute if score $t dke.fdk matches ..2 run return 0
function dke:fdk/sum_one {i:1}
function dke:fdk/sum_one {i:2}
function dke:fdk/sum_one {i:3}
execute unless entity @e[type=minecraft:marker,tag=dke.fdk.ds,limit=1] run function dke:fdk/sum_done
