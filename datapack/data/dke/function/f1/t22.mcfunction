# Torre: invoca 2 esqueletos wither a 10-18 bloques del jugador mas lejano (hostiles; desaparecen a los 30 s, wsk_tick). Una vez invocados la torre sigue con el cooldown normal enseguida (termina en t=3).
execute if score $tt dke.f1 matches 1 run function dke:f1/t22_init
execute if score $tt dke.f1 matches 3.. run function dke:f1/tower_end
