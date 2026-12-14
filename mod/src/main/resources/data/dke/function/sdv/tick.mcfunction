# DPB mod 1.0.69: parte de SUPER DIVE (Prime)
# cada tick mientras $sd>=1 (desde p2/sched): beacons en sd=2, 22 y 42 (1 s entre ellos)
scoreboard players add $sd dke.sq 1
execute unless entity @e[type=minecraft:marker,tag=dke.sdv.o,limit=1] run return run scoreboard players set $sd dke.sq 0
execute if score $sd dke.sq matches 2 run function dke:sdv/launch
execute if score $sd dke.sq matches 22 run function dke:sdv/launch
execute if score $sd dke.sq matches 42 run function dke:sdv/launch
execute if score $sd dke.sq matches 60.. run function dke:sdv/end
