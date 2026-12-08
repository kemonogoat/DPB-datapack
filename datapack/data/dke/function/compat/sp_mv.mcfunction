# ejecutor: beacon. Avanza hacia el centro describiendo una espiral horaria (rumbo = hacia el centro girado 35 grados); al llegar se funde en el pilar
scoreboard players add @s dke.hzang 1
execute store result storage dke:sp v double 0.001 run scoreboard players get @s dke.spv
function dke:compat/sp_go with storage dke:sp
execute positioned 0 ~ 0 if entity @s[distance=..3] run return run function dke:compat/sp_arrive
execute if score @s dke.hzang matches 500.. run kill @s
# DPB mod 1.0.8: el beacon es un pilar de luz del mod (500 bloques de alto: sin techo; el item se vacia) y hace dano al tocarlo
# (6 + empujon hacia fuera, /dpbhook pillarhit) como los pilares de The Final Roar. Ejecutor: beacon dke.sp.bm. Forzar: /dpb skip monologue
scoreboard players operation #pp dke.compat = @s dke.hzang
scoreboard players operation #pp dke.compat %= #2 dke.compat
execute if score #pp dke.compat matches 1 if score @s dke.spc matches 0 run dpbvfx pillar @s ffffff
execute if score #pp dke.compat matches 1 if score @s dke.spc matches 1 run dpbvfx pillar @s ff7ad9
execute if score #pp dke.compat matches 1 if score @s dke.spc matches 2 run dpbvfx pillar @s ff3df0
execute if score #pp dke.compat matches 1 if score @s dke.spc matches 3 run dpbvfx pillar @s 9b3bff
execute if score #pp dke.compat matches 1 if score @s dke.spc matches 4 run dpbvfx pillar @s 6a1fb8
execute positioned ~-2 -64 ~-2 if entity @a[dx=3,dy=400,dz=3,gamemode=!spectator,gamemode=!creative,limit=1] positioned ~2 ~ ~2 run dpbhook pillarhit 1.6 6
