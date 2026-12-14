# DPB mod 1.0.69: ATAQUE WIND MINES | Torres (Chaos Prison y Prime) | id t19
# DPB mod 1.0.69: ATAQUE que hace: 5 minas alrededor del jugador que estallan en cargas de viento / ejecutor: cristal torre / forzar: /dpb attack cp/t19
# Torre: 5 minas con aviso (glow BLANCO) alrededor del jugador mas lejano; explotan con un wind_charge cada una (3x3 = 9 wind charges por mina, v52) (al acercarse un jugador o a los 5 s). La torre sigue con el cooldown normal enseguida.
execute if score $tt dke.f1 matches 1 run function dke:f1/t19_init
execute if score $tt dke.f1 matches 3.. run function dke:f1/tower_end
