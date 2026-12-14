# DPB mod 1.0.69: ATAQUE SPELL | Chaos Prison (fase 1) | id a33
# DPB mod 1.0.69: ATAQUE que hace: al azar: colmillos que se cierran, levitacion o 3 vex por jugador (Java PrisonAttacks) / ejecutor: dragon / forzar: /dpb attack cp/a33
# DPB mod 1.0.41: ataque 33 de la Chaos Prison: HECHIZO, en Java (dpb.ai.dragon.PrisonAttacks; acaba cuando $cpx dke.f1 vuelve a 0) / ejecutor: dragon (f1/atk_tick) / forzar: /dpb attack cp/a33
execute if score $t dke.f1 matches 1 run dpbhook cpx spell
execute if score $t dke.f1 matches 3.. unless score $cpx dke.f1 matches 1 run function dke:f1/atk_end
