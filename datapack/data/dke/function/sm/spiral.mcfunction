# Ultimate v177: INVOCACION DE CRISTALES: espiral del centro: $sma brazos repartidos en 360 grados, girando 6 grados por tick / ejecutor: marcador dke.smc / forzar: automatico
scoreboard players add $smr dke.sm 6
scoreboard players operation $smr dke.sm %= #360 dke.sm
scoreboard players operation #st dke.sm = #360 dke.sm
scoreboard players operation #st dke.sm /= $sma dke.sm
scoreboard players operation #a dke.sm = $smr dke.sm
scoreboard players operation #k dke.sm = $sma dke.sm
function dke:sm/sp_loop
