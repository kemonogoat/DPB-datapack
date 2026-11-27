# v299 Torre (ejecutor: cristal): 5 rafagas de 5 calaveras wither (abanico -24..24) cada 0,5 s hacia el jugador mas lejano
execute if score $tt dke.f1 matches 1 run tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1xt
execute if score $tt dke.f1 matches 1 run function dke:f1/x1t_fire
execute if score $tt dke.f1 matches 11 run function dke:f1/x1t_fire
execute if score $tt dke.f1 matches 21 run function dke:f1/x1t_fire
execute if score $tt dke.f1 matches 31 run function dke:f1/x1t_fire
execute if score $tt dke.f1 matches 41 run function dke:f1/x1t_fire
execute if score $tt dke.f1 matches 52.. run function dke:f1/x1t_end
