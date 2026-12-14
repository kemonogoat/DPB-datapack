
#after 30 seconds, the dragon is forced into its perching phase

scoreboard players add @s trueEnding_bosstime2 1

execute if score @s trueEnding_bosstime2 matches 1 run dpbhook dset phase 0
execute if score @s trueEnding_bosstime2 matches 1..599 if predicate true_ending:condition/perching run dpbhook dset phase 0

execute if score @s[predicate=!true_ending:condition/dragonphase_perched] trueEnding_bosstime2 matches 601 run dpbhook dset phase 3
execute if score @s trueEnding_bosstime2 matches 621.. run scoreboard players set @s trueEnding_bosstime2 600

execute as @s[predicate=!true_ending:condition/dragonphase_perched] run dpbhook dset invul 1
execute as @s[predicate=true_ending:condition/dragonphase_perched] run dpbhook dset invul 0
# DPB mod 1.0.33: sin particulas end_rod alrededor del dragon. Ejecutor: dragon. Forzar: pelea normal.
