# DPB mod 1.0.69: ATAQUE SLAM | Chaos Prison (fase 1) | id a26
# DPB mod 1.0.69: ATAQUE que hace: 3 ondas que salen del suelo bajo la jaula; se esquivan saltando (Java PrisonAttacks) / ejecutor: dragon / forzar: /dpb attack cp/a26
# DPB mod 1.0.40: ataque 26 de la Chaos Prison: SLAM (3 ondas desde la jaula), en Java (dpb.ai.dragon.PrisonAttacks; acaba cuando $cpx dke.f1 vuelve a 0) / ejecutor: dragon (f1/atk_tick) / forzar: /dpb attack cp/a26
execute if score $t dke.f1 matches 1 run dpbhook cpx slam
execute if score $t dke.f1 matches 3.. unless score $cpx dke.f1 matches 1 run function dke:f1/atk_end
