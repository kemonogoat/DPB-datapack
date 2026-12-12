# Torre: 5 minas con aviso (glow BLANCO) alrededor del jugador mas lejano; explotan con un wind_charge cada una (3x3 = 9 wind charges por mina, v52) (al acercarse un jugador o a los 5 s). La torre sigue con el cooldown normal enseguida.
execute if score $tt dke.f1 matches 1 run function dke:f1/t19_init
execute if score $tt dke.f1 matches 3.. run function dke:f1/tower_end
