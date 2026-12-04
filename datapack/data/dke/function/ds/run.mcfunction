scoreboard players add $t dke.ds 1
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.ds.mark,scores={dke.phase=3},limit=1] run return run function dke:ds/end
execute unless entity @e[type=minecraft:marker,tag=dke.ds.top,limit=1] run return run function dke:ds/end
execute as @e[type=minecraft:ender_dragon,tag=dke.ds.mark,limit=1] at @n[type=minecraft:marker,tag=dke.ds.top] run function dke:ds/hold
execute if score $sg dke.ds matches 1.. run function dke:ds/sg_tick
# fase 1: ir al centro
execute if score $ph dke.ds matches 1 if score $t dke.ds matches 40.. run function dke:ds/to_warn
execute if score $ph dke.ds matches 2 run function dke:ds/ph2
execute if score $ph dke.ds matches 4 run function dke:ds/ph4
execute if score $ph dke.ds matches 5 run function dke:ds/ph5
# lineas y torres marcadas (cada 2 ticks)
scoreboard players operation $m dke.ds = $t dke.ds
scoreboard players operation $m dke.ds %= $2 dke.ds
execute if score $ph dke.ds matches 2..5 if score $m dke.ds matches 0 run function dke:ds/draw
# v148: lanzas (cada 5 s sobre cada jugador)
scoreboard players add $sp dke.ds 1
execute if score $sp dke.ds matches 100.. run function dke:ds/sp_wave
