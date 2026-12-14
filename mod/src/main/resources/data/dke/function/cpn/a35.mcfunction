# DPB mod 1.0.69: ATAQUE FIREBALLS | Chaos Prison (fase 1) | id a35
# DPB mod 1.0.69: ATAQUE que hace: 10 bolas de fuego que estallan al chocar (Java PrisonAttacks) / ejecutor: dragon / forzar: /dpb attack cp/a35
# DPB mod 1.0.41: ataque 35 de la Chaos Prison: BOLAS DE FUEGO, en Java (dpb.ai.dragon.PrisonAttacks; acaba cuando $cpx dke.f1 vuelve a 0) / ejecutor: dragon (f1/atk_tick) / forzar: /dpb attack cp/a35
execute if score $t dke.f1 matches 1 run dpbhook cpx fireballs
execute if score $t dke.f1 matches 3.. unless score $cpx dke.f1 matches 1 run function dke:f1/atk_end
