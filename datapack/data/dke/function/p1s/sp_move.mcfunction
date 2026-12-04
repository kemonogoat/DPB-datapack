# Ultimate v160: coloca un item de la espiral: angulo = dke.sxa + $sang; altura = (dke.sxh + onda triangular de 2,7 bloques) * r/30; deja estela / ejecutor: item dke.p1orb / forzar: automatico (sp_step)
scoreboard players operation #a dke.p1s = @s dke.sxa
scoreboard players operation #a dke.p1s += $sang dke.p1s
scoreboard players operation #a dke.p1s %= $360 dke.p1s
execute store result storage dke:p1s sp.a int 1 run scoreboard players get #a dke.p1s
# onda: |(2a mod 360) - 180| - 90 (de -90 a 90)
scoreboard players operation #t dke.p1s = #a dke.p1s
scoreboard players operation #t dke.p1s += #a dke.p1s
scoreboard players operation #t dke.p1s %= $360 dke.p1s
scoreboard players remove #t dke.p1s 180
execute if score #t dke.p1s matches ..-1 run scoreboard players operation #t dke.p1s *= $m1 dke.p1s
scoreboard players remove #t dke.p1s 90
scoreboard players set #c dke.p1s 3
scoreboard players operation #t dke.p1s *= #c dke.p1s
scoreboard players operation #t dke.p1s += @s dke.sxh
scoreboard players operation #t dke.p1s *= #r dke.p1s
scoreboard players set #c dke.p1s 3000
scoreboard players operation #t dke.p1s /= #c dke.p1s
execute store result storage dke:p1s sp.y double 0.01 run scoreboard players get #t dke.p1s
execute store result storage dke:p1s sp.r double 0.01 run scoreboard players get #r dke.p1s
function dke:p1s/sp_tp with storage dke:p1s sp
execute if entity @s[tag=dke.p1sh] at @s run particle minecraft:dust{color:[0.25,0.6,1.0],scale:1.8} ~ ~ ~ 0.15 0.15 0.15 0 3 force @a[distance=..200]
execute if entity @s[tag=dke.p1sh] at @s run particle minecraft:sculk_soul ~ ~ ~ 0.1 0.1 0.1 0.01 1 force @a[distance=..200]
execute if entity @s[tag=dke.p1sh] if score #m dke.p1s matches 0 at @s run particle minecraft:sculk_charge_pop ~ ~ ~ 0.2 0.2 0.2 0.02 2 force @a[distance=..200]
execute if entity @s[tag=dke.p1ns] at @s run particle minecraft:dust{color:[1.0,1.0,1.0],scale:1.8} ~ ~ ~ 0.15 0.15 0.15 0 3 force @a[distance=..200]
execute if entity @s[tag=dke.p1ns] at @s run particle minecraft:end_rod ~ ~ ~ 0.1 0.1 0.1 0.01 1 force @a[distance=..200]
execute if entity @s[tag=dke.p1ns] if score #m dke.p1s matches 0 at @s run particle minecraft:electric_spark ~ ~ ~ 0.2 0.2 0.2 0.05 2 force @a[distance=..200]
