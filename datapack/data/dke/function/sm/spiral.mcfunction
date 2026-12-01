# Ultimate v177: INVOCACION DE CRISTALES: espiral del centro: $sma brazos repartidos en 360 grados, girando 6 grados por tick / ejecutor: marcador dke.smc / forzar: automatico
scoreboard players add $smr dke.sm 6
scoreboard players operation $smr dke.sm %= #360 dke.sm
scoreboard players operation #st dke.sm = #360 dke.sm
scoreboard players operation #st dke.sm /= $sma dke.sm
scoreboard players operation #a dke.sm = $smr dke.sm
scoreboard players operation #k dke.sm = $sma dke.sm
function dke:sm/sp_loop
# Ultimate v178: nucleo de la galaxia y polvo de estrellas disperso (dust) / ejecutor: marcador dke.smc / forzar: automatico
particle minecraft:dust{color:[1.0,0.98,0.9],scale:2.2} ~ ~ ~ 0.3 0.1 0.3 0 4 force
particle minecraft:dust{color:[1.0,0.85,0.95],scale:0.6} ~ ~ ~ 7 0.4 7 0 6 force
particle minecraft:dust{color:[0.7,0.8,1.0],scale:0.6} ~ ~ ~ 9 0.4 9 0 6 force
