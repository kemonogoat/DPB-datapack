# DPB mod 1.0.69: ATAQUE BOUNCE | Chaos Prison (fase 1) | id a30
# DPB mod 1.0.69: ATAQUE que hace: 3 pulsos; quien esta en el suelo sale despedido hacia arriba (Java PrisonAttacks) / ejecutor: dragon / forzar: /dpb attack cp/a30
# DPB mod 1.0.40: ataque 30 de la Chaos Prison: REBOTE, en Java (dpb.ai.dragon.PrisonAttacks; acaba cuando $cpx dke.f1 vuelve a 0) / ejecutor: dragon (f1/atk_tick) / forzar: /dpb attack cp/a30
execute if score $t dke.f1 matches 1 run dpbhook cpx bounce
execute if score $t dke.f1 matches 3.. unless score $cpx dke.f1 matches 1 run function dke:f1/atk_end
