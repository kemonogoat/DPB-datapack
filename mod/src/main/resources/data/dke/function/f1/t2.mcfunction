# DPB mod 1.0.69: ATAQUE TOWER SKULLS | Torres (Chaos Prison y Prime) | id t2
# DPB mod 1.0.69: ATAQUE que hace: calaveras wither hacia el jugador mas lejano / ejecutor: cristal torre / forzar: /dpb attack cp/t2
execute if score $tt dke.f1 matches 1 run scoreboard players set $n dke.f1 0
scoreboard players operation $m dke.f1 = $tt dke.f1
scoreboard players remove $m dke.f1 1
scoreboard players operation $m dke.f1 %= $8 dke.f1
execute if score $m dke.f1 matches 0 run function dke:f1/t2_fire
execute if score $tt dke.f1 matches 76.. run function dke:f1/tower_end
