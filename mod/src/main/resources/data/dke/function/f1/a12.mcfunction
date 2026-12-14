# DPB mod 1.0.69: ATAQUE CREEPER MARK | Chaos Prison (fase 1) | id a12
# DPB mod 1.0.69: ATAQUE que hace: 3 veces marca al jugador mas lejano y deja un creeper inmovil / ejecutor: dragon / forzar: /dpb attack cp/a12
# v39 Dragon: 3 veces, marca al jugador mas lejano con humo negro 2 s (sigue al jugador) y deja un creeper SIN cargar (inmovil, mecha normal)
execute if score $t dke.f1 matches 1 run function dke:f1/a12_init
execute if score $t dke.f1 matches 1..40 run function dke:f1/a12_mark
execute if score $t dke.f1 matches 40 run function dke:f1/a12_spawn
execute if score $t dke.f1 matches 41 run function dke:f1/a12_init
execute if score $t dke.f1 matches 41..80 run function dke:f1/a12_mark
execute if score $t dke.f1 matches 80 run function dke:f1/a12_spawn
execute if score $t dke.f1 matches 81 run function dke:f1/a12_init
execute if score $t dke.f1 matches 81..120 run function dke:f1/a12_mark
execute if score $t dke.f1 matches 120 run function dke:f1/a12_spawn
execute if score $t dke.f1 matches 126.. run function dke:f1/atk_end
