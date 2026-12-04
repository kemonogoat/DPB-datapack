# Ultimate v195: tras el corte la X se queda dibujada (cada 2 ticks) / ejecutor: marcador dke.pkm / forzar: automatico (pk_seq 46-60)
scoreboard players operation #m dke.p1s = $pkt dke.p1s
scoreboard players operation #m dke.p1s %= $2 dke.f1
execute if score #m dke.p1s matches 0 run function dke:p1s/pk/s10
