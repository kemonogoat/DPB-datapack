# DPB mod 1.0.69: ATAQUE WITHER BURST | Chaos Prison (fase 1) | id a14
# DPB mod 1.0.69: ATAQUE que hace: 5 rafagas de 5 calaveras wither en abanico / ejecutor: dragon / forzar: /dpb attack wither_burst_dragon
# v299 Dragon (ejecutor: dragon): 5 rafagas de 5 calaveras wither (abanico -24..24) cada 0,5 s hacia el jugador mas lejano
execute if score $t dke.f1 matches 1 run tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1xd
execute if score $t dke.f1 matches 1 run function dke:f1/x1d_fire
execute if score $t dke.f1 matches 11 run function dke:f1/x1d_fire
execute if score $t dke.f1 matches 21 run function dke:f1/x1d_fire
execute if score $t dke.f1 matches 31 run function dke:f1/x1d_fire
execute if score $t dke.f1 matches 41 run function dke:f1/x1d_fire
execute if score $t dke.f1 matches 52.. run function dke:f1/x1d_end
