# DPB mod 1.0.69: ATAQUE SCULK VERTICAL x5 | Set of Fools (fase 0) | id t17
# DPB mod 1.0.69: ATAQUE que hace: 5 ciclos de SCULK VERTICAL con marca que salta / ejecutor: cristal torre / forzar: /dpb attack cp/t17
# DPB mod 1.0.17: SCULK VERTICAL repetido: 5 ciclos de 60 ticks; la marca salta 2 s entre puntos del suelo al azar junto a los jugadores (f1/t17_mark), en el 41 se traza el circulo y en el 54 (antes 60) sale el laser hacia arriba / ejecutor: cristal torre / forzar: /function dke:force/cp/t17
scoreboard players set $60 dke.f1 60
scoreboard players operation $c17 dke.f1 = $tt dke.f1
scoreboard players remove $c17 dke.f1 1
scoreboard players operation $c17 dke.f1 %= $60 dke.f1
scoreboard players add $c17 dke.f1 1
execute if score $tt dke.f1 matches 301.. run return run function dke:f1/tower_end
execute if score $c17 dke.f1 matches 1 run function dke:f1/t1_init
execute if score $c17 dke.f1 matches 1..40 run function dke:f1/t17_mark
execute if score $c17 dke.f1 matches 41 at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] positioned over motion_blocking run dpbvfx fx sculkmark ~ ~ ~ ~ ~1 ~ 1fc8c0 2.6 14
execute if score $c17 dke.f1 matches 41..53 run function dke:f1/t1_hold
execute if score $c17 dke.f1 matches 54 run function dke:f1/t17_fire
# anillo pequeno donde esta la marca mientras salta
execute if score $c17 dke.f1 matches 1..40 at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] positioned over motion_blocking run dpbvfx groundring @e[type=minecraft:marker,tag=dke.f1mark,limit=1] 1fc8c0 1.2 3
