# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# Ultimate v207: tick de FURIOUS DISK: $ph dke.fdk 1 invocacion / 2 viaje / 3 corte (600 ticks) ; sin dragon en Prime se limpia / ejecutor: global (compat/phase_tick) / forzar: /function dke:force/furious_disk
execute if score $fka dke.fdk matches 1.. run scoreboard players remove $fka dke.fdk 1
execute unless entity @e[type=minecraft:marker,tag=dke.fdk.c,limit=1] run return run function dke:fdk/clean
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4},limit=1] run return run function dke:fdk/clean
scoreboard players add $t dke.fdk 1
# DPB mod 1.0: aro de sierra de fuego del mod en cada disco, renovado cada 10 ticks / ejecutor: global / forzar: /function dke:force/furious_disk
execute if score 10tick trueEnding_clock matches 1 run dpbvfx spin @e[type=minecraft:marker,tag=dke.fdk.c] disk 6.6 ff6a1a 14
function dke:fdk/spin {i:1}
function dke:fdk/spin {i:2}
function dke:fdk/spin {i:3}
execute if score $ph dke.fdk matches 1 run function dke:fdk/p_sum
execute if score $ph dke.fdk matches 2 run function dke:fdk/p_mv
execute if score $ph dke.fdk matches 3 run function dke:fdk/p_cut
