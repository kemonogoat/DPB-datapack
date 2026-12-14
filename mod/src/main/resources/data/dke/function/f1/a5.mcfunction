# DPB mod 1.0.69: ATAQUE WIND BARRAGE | Chaos Prison (fase 1) | id a5
# DPB mod 1.0.69: ATAQUE que hace: cargas de viento hacia el jugador mas lejano / ejecutor: dragon / forzar: /dpb attack cp/a5
execute if score $t dke.f1 matches 1 run scoreboard players set $n dke.f1 0
execute if score $t dke.f1 matches 1 run scoreboard players set $s dke.f1 0
scoreboard players remove $s dke.f1 1
execute if score $s dke.f1 matches ..0 run function dke:f1/a5_fire
