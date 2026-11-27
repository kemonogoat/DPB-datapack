# Etapa 3: cae despacio girando (primeros $F ticks); los ultimos 60 ticks esta sobre el punto del dragon y gira cada vez mas rapido, con warden.roar (d=1) y despues wither.ambient (d=30); al acabar se rompe y empieza la Chaos Prison
scoreboard players add $p1i dke.p1s 1
execute if score $p1i dke.p1s <= $F dke.p1s run scoreboard players operation $sy dke.p1s -= $sdy dke.p1s
execute if score $p1i dke.p1s > $F dke.p1s run scoreboard players set $sy dke.p1s 200
scoreboard players operation $sy dke.p1s > $200 dke.p1s
scoreboard players set $spd dke.p1s 12
scoreboard players operation $d dke.p1s = $p1i dke.p1s
scoreboard players operation $d dke.p1s -= $F dke.p1s
execute if score $d dke.p1s matches 1.. run scoreboard players operation $spd dke.p1s += $d dke.p1s
scoreboard players operation $ang dke.p1s += $spd dke.p1s
scoreboard players operation $ang dke.p1s %= $360 dke.p1s
scoreboard players operation $ai dke.p1s = $ang dke.p1s
scoreboard players operation $ai dke.p1s /= $6 dke.p1s
execute store result storage dke:p1s s.y double 0.01 run scoreboard players get $sy dke.p1s
execute as @e[type=minecraft:marker,tag=dke.p1tgt,limit=1] at @s run function dke:p1s/star_pos with storage dke:p1s s
# v239: la galaxia ya no gira (item 2D siempre de frente, billboard center)
execute if score $p1i dke.p1s <= $F dke.p1s run function dke:p1s/orb_step
scoreboard players operation $mg dke.p1s = $L dke.p1s
scoreboard players remove $mg dke.p1s 2
execute if score $p1i dke.p1s = $mg dke.p1s run function dke:p1s/orb_merge
execute if score $p1i dke.p1s matches 1 at @e[type=minecraft:marker,tag=dke.p1tgt,limit=1] run function dke:p1s/roar
execute if score $p1i dke.p1s matches 14 at @e[type=minecraft:marker,tag=dke.p1tgt,limit=1] run function dke:p1s/wither
execute if score $d dke.p1s matches 1.. as @e[type=minecraft:item_display,tag=dke.p1star] at @s run particle minecraft:end_rod ~ ~ ~ 3 3 3 0.02 3 force @a[distance=..110]
execute if score $d dke.p1s matches 6.. as @e[type=minecraft:item_display,tag=dke.p1star] at @s run particle minecraft:electric_spark ~ ~ ~ 4 4 4 0.1 6 force @a[distance=..110]
execute if score $p1i dke.p1s = $ti dke.p1s run function dke:p1s/sting
execute if score $p1i dke.p1s >= $L dke.p1s run function dke:p1s/to_s4
