damage @s 1.0 magic by @n[type=minecraft:ender_dragon,tag=dke.started]
stopsound @s hostile block.beacon.power_select
playsound block.beacon.power_select hostile @s ~ ~ ~ 0.7 2
execute if predicate dke:chance/50 run particle minecraft:entity_effect{color:[0.780,1.000,1.000,1.0]} ~ ~0.75 ~ 0 0 0 1 1 normal