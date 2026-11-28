scoreboard players add $n dke.sq 1
particle dust{color:[1.000,0.050,0.050],scale:2} ~ ~ ~ 0.1 0.1 0.1 0 3 force @a[distance=..250]
particle electric_spark ~ ~ ~ 0.3 0.3 0.3 0 1 force @a[distance=..250]
execute if predicate true_ending:chance/50_percent run particle end_rod ^ ^ ^ ^ ^ ^10000000000000000000000 0.0000000000000000000009 0 force @a[distance=..256]
execute positioned ~ ~-1 ~ if entity @a[tag=dke.rpr.t,distance=..1.6,limit=1] run scoreboard players set $rh dke.sq 1
# Ultimate v115: nucleo y espiral del rayo. Forzar: /function dke:force/reaper
function dke:rpr/ray_fx with storage dke:rpr fx
execute unless block ~ ~ ~ #true_ending:air run return 0
execute unless score $n dke.sq matches 300.. positioned ^ ^ ^1 run function dke:rpr/ray
