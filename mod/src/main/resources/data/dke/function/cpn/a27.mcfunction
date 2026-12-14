# DPB mod 1.0.69: ATAQUE METEORS | Chaos Prison (fase 1) | id a27
# DPB mod 1.0.69: ATAQUE que hace: 16 meteoritos con marca en el suelo, la mitad sobre jugadores (Java PrisonAttacks) / ejecutor: dragon / forzar: /dpb attack cp/a27
# DPB mod 1.0.40: ataque 27 de la Chaos Prison: METEORS, en Java (dpb.ai.dragon.PrisonAttacks; acaba cuando $cpx dke.f1 vuelve a 0) / ejecutor: dragon (f1/atk_tick) / forzar: /dpb attack cp/a27
execute if score $t dke.f1 matches 1 run dpbhook cpx meteors
execute if score $t dke.f1 matches 3.. unless score $cpx dke.f1 matches 1 run function dke:f1/atk_end
