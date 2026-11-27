scoreboard players add $n dke.sq 1
particle dust{color:[1.0,0.2,0.2],scale:0.7} ~ ~ ~ 0 0 0 0 1 force @a[distance=..250]
execute unless block ~ ~ ~ #true_ending:air run return 0
execute unless score $n dke.sq matches 300.. positioned ^ ^ ^1.5 run function dke:rpr/warn
