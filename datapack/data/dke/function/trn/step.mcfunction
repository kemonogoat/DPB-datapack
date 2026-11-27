scoreboard players add $tn dke.sq 1
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.trn.mark] run return run function dke:trn/end
execute if score $twc dke.sq matches 1 run return run function dke:trn/flight
execute if score $tn dke.sq matches 5.. unless entity @e[type=minecraft:marker,tag=tornado_core] run function dke:trn/end
execute if score $tn dke.sq matches 700.. run function dke:trn/end
