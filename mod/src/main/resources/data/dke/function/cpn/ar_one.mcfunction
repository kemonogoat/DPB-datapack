# Ultimate v198: a21: una flecha con desvio al azar (+-6 grados a los lados, +-3.5 en vertical) / ejecutor: dragon / forzar: /function dke:force/cp/a21
tag @p[gamemode=!spectator,predicate=dke:dragon_lair] add dke.cpnt
execute store result storage dke:f1 cpa.y float 0.1 run random value -60..60
execute store result storage dke:f1 cpa.p float 0.1 run random value -35..35
function dke:cpn/ar_aim with storage dke:f1 cpa
tag @a remove dke.cpnt
