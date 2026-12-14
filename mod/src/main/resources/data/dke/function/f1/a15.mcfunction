# DPB mod 1.0.69: ATAQUE FIRE BARRAGE | Chaos Prison (fase 1) | id a15
# DPB mod 1.0.69: ATAQUE que hace: 10 cargas igneas, una cada 0,3 s / ejecutor: dragon / forzar: /dpb attack fire_barrage_dragon
# v299 Dragon (ejecutor: dragon): 10 cargas igneas (small_fireball) hacia el jugador mas lejano, una cada 0,3 s (6 ticks)
execute if score $t dke.f1 matches 1 run tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1xd
execute if score $t dke.f1 matches 1 run function dke:f1/x2d_fire
execute if score $t dke.f1 matches 7 run function dke:f1/x2d_fire
execute if score $t dke.f1 matches 13 run function dke:f1/x2d_fire
execute if score $t dke.f1 matches 19 run function dke:f1/x2d_fire
execute if score $t dke.f1 matches 25 run function dke:f1/x2d_fire
execute if score $t dke.f1 matches 31 run function dke:f1/x2d_fire
execute if score $t dke.f1 matches 37 run function dke:f1/x2d_fire
execute if score $t dke.f1 matches 43 run function dke:f1/x2d_fire
execute if score $t dke.f1 matches 49 run function dke:f1/x2d_fire
execute if score $t dke.f1 matches 55 run function dke:f1/x2d_fire
execute if score $t dke.f1 matches 62.. run function dke:f1/x2d_end
