# DPB mod 1.0.69: ATAQUE DOUBLE TRU.E LASER | Chaos Prison (fase 1) | id a7
# DPB mod 1.0.69: ATAQUE que hace: dos laseres de TRU.E seguidos / ejecutor: dragon / forzar: /dpb attack cp/a7
execute if score $t dke.f1 matches 1 run scoreboard players set @s trueEnding_bosstime 2001
execute if score $t dke.f1 matches 1 run scoreboard players set $k dke.f1 1
execute if score $t dke.f1 matches 10.. if score $k dke.f1 matches 1 if score @s trueEnding_bosstime matches 219 run function dke:f1/a7_second
execute if score $t dke.f1 matches 10.. if score $k dke.f1 matches 2 if score @s trueEnding_bosstime matches 219 run function dke:f1/atk_end
execute if score $t dke.f1 matches 2400.. run function dke:f1/atk_end
