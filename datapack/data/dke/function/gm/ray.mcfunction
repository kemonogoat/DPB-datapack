# laser del raycast de TRUE ENDING (misma forma que true_ending:boss/laser/raycast) pero el dano solo afecta a jugadores
scoreboard players add $n dke.gm 1
execute unless entity @s[tag=dke.hcg] run particle dust{color:[1.000,0.075,0.973],scale:1.5} ~ ~ ~ 0.3 0.3 0.3 0 2 force @a[distance=..250]
execute unless entity @s[tag=dke.hcg] run particle electric_spark ~ ~ ~ 0.3 0.3 0.3 0 1 force @a[distance=..250]
execute unless entity @s[tag=dke.hcg] if predicate true_ending:chance/2_percent run particle dragon_breath ~ ~ ~ .3 .3 .3 .1 1 force @a[distance=..250]
execute unless entity @s[tag=dke.hcg] if predicate true_ending:chance/50_percent run particle end_rod ^ ^ ^ ^ ^ ^10000000000000000000000 0.0000000000000000000009 0 force @a[distance=..256]
# v34: version minima del laser en FURIOUS HYPERCHARGE (1 particula al 10 % por bloque)
execute if entity @s[tag=dke.hcg] if predicate true_ending:chance/10_percent run particle dust{color:[1.000,0.075,0.973],scale:1.5} ~ ~ ~ 0 0 0 0 1 force @a[distance=..250]
execute positioned ~ ~-1 ~ as @a[gamemode=!spectator,distance=..1.5] at @s run function dke:gm/hit
execute unless block ~ ~ ~ #true_ending:air run return run function dke:gm/impact
execute unless score $n dke.gm matches 128.. positioned ^ ^ ^1 run function dke:gm/ray
