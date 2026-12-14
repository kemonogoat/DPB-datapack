# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# Ultimate v207: alguien cruzo una linea: cada disco pasa a la punta siguiente (fdk/adv) y salen los 3 (fdk/go) / ejecutor: global (fdk/p_cut) / forzar: /function dke:force/furious_disk
execute at @e[type=minecraft:marker,tag=dke.fdk.c] run playsound minecraft:block.beacon.power_select hostile @a[distance=..128] ~ ~ ~ 3 0.5
execute at @e[type=minecraft:marker,tag=dke.fdk.c] run particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force @a[distance=..128]
function dke:fdk/adv {i:1}
function dke:fdk/adv {i:2}
function dke:fdk/adv {i:3}
function dke:fdk/go
