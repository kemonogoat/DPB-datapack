# DPB mod 1.0.69: ATAQUE END RODS | Chaos Prison (fase 1) | id a28
# DPB mod 1.0.69: ATAQUE que hace: 3 anillos de varas del End que brotan del suelo hacia fuera (Java PrisonAttacks) / ejecutor: dragon / forzar: /dpb attack cp/a28
# DPB mod 1.0.40: ataque 28 de la Chaos Prison: END RODS, en Java (dpb.ai.dragon.PrisonAttacks; acaba cuando $cpx dke.f1 vuelve a 0) / ejecutor: dragon (f1/atk_tick) / forzar: /dpb attack cp/a28
execute if score $t dke.f1 matches 1 run dpbhook cpx rods
execute if score $t dke.f1 matches 3.. unless score $cpx dke.f1 matches 1 run function dke:f1/atk_end
