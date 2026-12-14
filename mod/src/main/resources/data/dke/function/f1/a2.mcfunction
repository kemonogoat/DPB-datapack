# DPB mod 1.0.69: ATAQUE SHULKER VOLLEY | Chaos Prison (fase 1) | id a2
# DPB mod 1.0.69: ATAQUE que hace: 12 balas de shulker rectas hacia el jugador, una cada 4 ticks / ejecutor: dragon / forzar: /dpb attack cp/a2
execute if score $t dke.f1 matches 1 in minecraft:the_end run function dke:f1/bullets
execute if score $t dke.f1 matches 40.. unless entity @e[type=minecraft:shulker_bullet,tag=dke.bullet,limit=1] run function dke:f1/atk_end
execute if score $t dke.f1 matches 400.. run kill @e[type=minecraft:shulker_bullet,tag=dke.bullet]
execute if score $t dke.f1 matches 400.. run function dke:f1/atk_end
