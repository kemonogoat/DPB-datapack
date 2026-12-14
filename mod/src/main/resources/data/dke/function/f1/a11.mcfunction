# DPB mod 1.0.69: ATAQUE TOWER BEACONS | Chaos Prison (fase 1) | id a11
# DPB mod 1.0.69: ATAQUE que hace: las torres marcan al dragon 5 s y el dragon lanza 5 rafagas de 5 beacons / ejecutor: dragon / forzar: /dpb attack cp/a11
# Ataque de dragon con TODAS las torres: las torres activas marcan al dragon 5 s (linea de end_rod + sonido de carga del laser TE); luego el dragon lanza 5 rafagas (cada 3 s) de 5 beacons (9 b/s, 100 bloques). Termina 10 s despues de la ultima rafaga (t=541). Sin regeneracion de torres y con todos los cooldowns congelados ($big=1) mientras dura.
execute if score $t dke.f1 matches 1 run function dke:f1/a11_init
execute if score $t dke.f1 matches 1..100 run function dke:f1/a11_lines
execute if score $t dke.f1 matches 61 run playsound minecraft:block.beacon.activate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 1
execute if score $t dke.f1 matches 101 run playsound minecraft:block.beacon.deactivate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 1
execute if score $t dke.f1 matches 101..110 run function dke:f1/a11_crit
execute if score $t dke.f1 matches 101 as @e[type=minecraft:marker,tag=dke.f1bpos] at @s run function dke:f1/walls_on_big
execute if score $t dke.f1 matches 101 run function dke:f1/a11_volley
execute if score $t dke.f1 matches 161 run function dke:f1/a11_volley
execute if score $t dke.f1 matches 221 run function dke:f1/a11_volley
execute if score $t dke.f1 matches 281 run function dke:f1/a11_volley
execute if score $t dke.f1 matches 341 run function dke:f1/a11_volley
execute if score $t dke.f1 matches 541.. run function dke:f1/a11_end
