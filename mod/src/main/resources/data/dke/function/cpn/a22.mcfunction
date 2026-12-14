# DPB mod 1.0.69: ATAQUE GROUND SWORDS | Chaos Prison (fase 1) | id a22
# DPB mod 1.0.69: ATAQUE que hace: 20 veces se marca el suelo bajo cada jugador y 1 s despues sale una espada / ejecutor: dragon / forzar: /dpb attack cp/a22
# Ultimate v198: a22 ESPADAS DEL SUELO: 20 veces (cada 15 ticks) se marca el suelo bajo cada jugador; 1 s despues sale una espada del suelo (dano 10, f1/cph) / ejecutor: dragon / forzar: /function dke:force/cp/a22
execute if score $t dke.f1 matches 1 run scoreboard players set $n dke.f1 0
execute if score $t dke.f1 matches 1 run scoreboard players set $15 dke.f1 15
scoreboard players operation $m3 dke.f1 = $t dke.f1
scoreboard players operation $m3 dke.f1 %= $15 dke.f1
execute if score $m3 dke.f1 matches 1 if score $n dke.f1 matches ..19 run function dke:cpn/sw_wave
execute as @e[type=minecraft:marker,tag=dke.cpnsw] at @s run function dke:cpn/sw_tick
execute if score $n dke.f1 matches 20.. unless entity @e[type=minecraft:marker,tag=dke.cpnsw,limit=1] run function dke:f1/atk_end
