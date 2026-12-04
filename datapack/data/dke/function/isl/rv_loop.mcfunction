# Ultimate v172: RIO: un paso del rio y repite (#n pasos por tick) / ejecutor: cursor dke.isl.rvc / forzar: function dke:isl/river_new
execute at @s run tp @s ^ ^ ^0.5
execute at @s positioned over motion_blocking_no_leaves run function dke:isl/rv_step
scoreboard players add $rvs dke.isl 1
scoreboard players remove #n dke.isl 1
execute if score #n dke.isl matches 1.. if score $rvs dke.isl matches ..599 run function dke:isl/rv_loop
