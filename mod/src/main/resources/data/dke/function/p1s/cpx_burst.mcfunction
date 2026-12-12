# Ultimate v191: rafaga de la explosion del inicio de Chaos Prison: particulas que salen disparadas en todas direcciones (morado, blanco, estrella y eco) / ejecutor: posicion del centro (cpi_end y cpx_tick 4, 8) / forzar: execute positioned <x y z> run function dke:p1s/cpx_burst
particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force @a[distance=..200]
particle minecraft:end_rod ~ ~ ~ 0 0 0 1.4 250 force @a[distance=..200]
particle minecraft:firework ~ ~ ~ 0 0 0 1.1 200 force @a[distance=..200]
particle minecraft:dragon_breath ~ ~ ~ 0 0 0 0.9 250 force @a[distance=..200]
particle minecraft:electric_spark ~ ~ ~ 0 0 0 1.6 120 force @a[distance=..200]
particle minecraft:soul_fire_flame ~ ~ ~ 0 0 0 0.9 120 force @a[distance=..200]
particle minecraft:sculk_soul ~ ~ ~ 0 0 0 0.6 60 force @a[distance=..200]
playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 8 0.5 0.6
