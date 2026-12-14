# DPB mod 1.0.69: ATAQUE FIRE BARRAGE (torre) | Torres (Chaos Prison y Prime) | id t25
# DPB mod 1.0.69: ATAQUE que hace: 10 cargas igneas, una cada 0,3 s / ejecutor: cristal torre / forzar: /dpb attack fire_barrage_tower
# v299 Torre (ejecutor: cristal): 10 cargas igneas (small_fireball) hacia el jugador mas lejano, una cada 0,3 s (6 ticks)
execute if score $tt dke.f1 matches 1 run tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1xt
execute if score $tt dke.f1 matches 1 run function dke:f1/x2t_fire
execute if score $tt dke.f1 matches 7 run function dke:f1/x2t_fire
execute if score $tt dke.f1 matches 13 run function dke:f1/x2t_fire
execute if score $tt dke.f1 matches 19 run function dke:f1/x2t_fire
execute if score $tt dke.f1 matches 25 run function dke:f1/x2t_fire
execute if score $tt dke.f1 matches 31 run function dke:f1/x2t_fire
execute if score $tt dke.f1 matches 37 run function dke:f1/x2t_fire
execute if score $tt dke.f1 matches 43 run function dke:f1/x2t_fire
execute if score $tt dke.f1 matches 49 run function dke:f1/x2t_fire
execute if score $tt dke.f1 matches 55 run function dke:f1/x2t_fire
execute if score $tt dke.f1 matches 62.. run function dke:f1/x2t_end
