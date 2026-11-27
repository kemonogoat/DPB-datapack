# Ejecutor: jugador (en su posicion). Crea 2 marcadores dke.f1prm a 10-18 bloques de el (spreadplayers, separados al menos 10), como los pillagers de v51
summon minecraft:marker ~ ~ ~ {Tags:["dke.f1prm"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.f1prm"]}
spreadplayers ~ ~ 10 18 false @e[type=minecraft:marker,tag=dke.f1prm]
