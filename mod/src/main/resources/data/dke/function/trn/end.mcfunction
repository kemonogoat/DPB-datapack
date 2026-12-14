# DPB mod 1.0.69: parte de BLACK HOLE (Prime)
function tornado:stop
kill @e[type=minecraft:wind_charge,tag=dke.trn.wc]
kill @e[type=minecraft:marker,tag=dke.trn.wm]
scoreboard players set $twc dke.sq 0
execute as @e[type=minecraft:ender_dragon,tag=dke.trn.mark] run tag @s remove trueEnding_inattack
tag @e[type=minecraft:ender_dragon,tag=dke.trn.mark] remove dke.trn.mark
scoreboard players set $tn dke.sq 0
