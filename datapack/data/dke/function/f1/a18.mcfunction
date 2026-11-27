# v299 Dragon (ejecutor: dragon): lanza una TNT ya encendida (mecha 4 s) hacia el jugador mas lejano; aparece a 5 bloques por delante del origen para no chocar con su estructura
execute if score $t dke.f1 matches 1 run tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1xd
execute if score $t dke.f1 matches 2 run function dke:f1/x5d_fire
execute if score $t dke.f1 matches 20.. run function dke:f1/x5d_end
