execute if score $t dke.f1 matches 1 run scoreboard players set @s trueEnding_bosstime 2001
execute if score $t dke.f1 matches 1 run scoreboard players set $k dke.f1 1
execute if score $t dke.f1 matches 10.. if score $k dke.f1 matches 1 if score @s trueEnding_bosstime matches 219 run function dke:f1/a7_second
execute if score $t dke.f1 matches 10.. if score $k dke.f1 matches 2 if score @s trueEnding_bosstime matches 219 run function dke:f1/atk_end
execute if score $t dke.f1 matches 2400.. run function dke:f1/atk_end
