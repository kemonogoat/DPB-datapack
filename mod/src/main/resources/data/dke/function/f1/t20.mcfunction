# Torre: invoca 2 illagers (pillager, a 10-18 bloques del jugador mas lejano) con ballesta multishot que dispara flechas Power 2 (Ultimate v89); SIN IA (Ultimate v87): inmovil, mira al jugador y dispara por script cada $pfr ticks (1 s); 15 s y desaparece (pil_tick). La torre sigue con el cooldown normal enseguida.
execute if score $tt dke.f1 matches 1 run function dke:f1/t20_init
execute if score $tt dke.f1 matches 3.. run function dke:f1/tower_end
