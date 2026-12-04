# v187: laser blanco del DEATHSTRIKE = raycast del laser de TRUE ENDING (true_ending:boss/laser/raycast): avanza de 1 en 1 hasta chocar con un bloque (suelo), sin cortarse en el aire; particulas: dust blanco, electric_spark, dragon_breath 2 % y haz end_rod 50 %.
# v28: particulas del rayo de TRUE ENDING tal cual (true_ending:boss/laser/raycast: dust x2 scale 1 spread .3, electric_spark, dragon_breath 2 %, haz end_rod 50 %), solo cambia el color del dust (blanco / negro)
scoreboard players add $n dke.ds 1
particle dust{color:[1.000,1.000,1.000],scale:1} ~ ~ ~ .3 .3 .3 0 2 force @a[distance=..250]
particle electric_spark ~ ~ ~ 0.3 0.3 0.3 0 1 force @a[distance=..250]
execute if predicate true_ending:chance/2_percent run particle dragon_breath ~ ~ ~ .3 .3 .3 .1 1 force @a[distance=..250]
execute if predicate true_ending:chance/50_percent run particle end_rod ^ ^ ^ ^ ^ ^10000000000000000000000 0.0000000000000000000009 0 force @a[distance=..256]
# Ultimate v122: espiral roja. Forzar: /function dke:force/deathstrike
function dke:ds/bm_sp
execute unless block ~ ~ ~ #true_ending:air run return 0
execute unless score $n dke.ds matches 300.. positioned ^ ^ ^1 run function dke:ds/bm_a
