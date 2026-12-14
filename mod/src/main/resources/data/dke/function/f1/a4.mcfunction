# DPB mod 1.0.69: ATAQUE TRU.E LASER | Chaos Prison (fase 1) | id a4
# DPB mod 1.0.69: ATAQUE que hace: el laser de TRU.E (bosstime 2001; vfx.client.TeLaser) / ejecutor: dragon / forzar: /dpb attack cp/a4
execute if score $t dke.f1 matches 1 run scoreboard players set @s trueEnding_bosstime 2001
execute if score $t dke.f1 matches 10.. if score @s trueEnding_bosstime matches 219 run function dke:f1/atk_end
execute if score $t dke.f1 matches 1200.. run function dke:f1/atk_end
