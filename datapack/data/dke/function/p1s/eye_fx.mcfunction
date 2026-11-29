# Ultimate v160: efectos del ojo durante la animacion: absorbe particulas, anillo cada 20 ticks, chispas al final y crece (tick 82) / ejecutor: ojo dke.p1star / forzar: automatico (s3)
particle minecraft:reverse_portal ~ ~ ~ 0.8 0.8 0.8 0.04 5 force @a[distance=..200]
particle minecraft:portal ~ ~ ~ 1.5 1.5 1.5 1.2 6 force @a[distance=..200]
scoreboard players operation #m dke.p1s = $p1i dke.p1s
scoreboard players operation #m dke.p1s %= $20 dke.p1s
execute if score #m dke.p1s matches 0 run function dke:p1s/eye_ring
execute if score $p1i dke.p1s matches 82 run data merge entity @s {start_interpolation:0,interpolation_duration:230,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[7f,7f,7f],right_rotation:[0f,0f,0f,1f]}}
execute if score $p1i dke.p1s matches 300.. run particle minecraft:electric_spark ~ ~ ~ 3 3 3 0.1 6 force @a[distance=..200]
execute if score $p1i dke.p1s matches 300.. run particle minecraft:end_rod ~ ~ ~ 3 3 3 0.02 3 force @a[distance=..200]
execute if score $p1i dke.p1s matches 82 run playsound minecraft:block.beacon.activate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 8 0.5 0.5
execute if score $p1i dke.p1s matches 300 run playsound minecraft:block.beacon.power_select hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 8 0.5 0.5
