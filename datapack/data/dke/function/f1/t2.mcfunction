execute if score $tt dke.f1 matches 1 run scoreboard players set $n dke.f1 0
scoreboard players operation $m dke.f1 = $tt dke.f1
scoreboard players remove $m dke.f1 1
scoreboard players operation $m dke.f1 %= $8 dke.f1
execute if score $m dke.f1 matches 0 run function dke:f1/t2_fire
execute if score $tt dke.f1 matches 76.. run function dke:f1/tower_end
