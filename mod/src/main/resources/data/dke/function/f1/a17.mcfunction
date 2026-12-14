# DPB mod 1.0.69: ATAQUE FANG CROSS | Chaos Prison (fase 1) | id a17
# DPB mod 1.0.69: ATAQUE que hace: un + de colmillos sobre el jugador que se cierra hacia el centro / ejecutor: dragon / forzar: /dpb attack fang_cross_dragon
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# v299 Dragon (ejecutor: dragon): un + de fangs de evoker (brazos de 8 bloques) sobre el jugador mas lejano: 2 s de aviso con particulas y se cierran desde los extremos hasta el centro (1 anillo cada 2 ticks)
execute if score $t dke.f1 matches 1 run function dke:f1/x4d_init
scoreboard players operation $fxm dke.f1 = $t dke.f1
scoreboard players operation $fxm dke.f1 %= $2 dke.f1
execute if score $t dke.f1 matches 1..40 if score $fxm dke.f1 matches 1 run function dke:f1/x4d_warn
execute if score $t dke.f1 matches 41 run function dke:f1/x4d_r8
execute if score $t dke.f1 matches 43 run function dke:f1/x4d_r7
execute if score $t dke.f1 matches 45 run function dke:f1/x4d_r6
execute if score $t dke.f1 matches 47 run function dke:f1/x4d_r5
execute if score $t dke.f1 matches 49 run function dke:f1/x4d_r4
execute if score $t dke.f1 matches 51 run function dke:f1/x4d_r3
execute if score $t dke.f1 matches 53 run function dke:f1/x4d_r2
execute if score $t dke.f1 matches 55 run function dke:f1/x4d_r1
execute if score $t dke.f1 matches 57 run function dke:f1/x4d_r0
execute if score $t dke.f1 matches 62.. run function dke:f1/x4d_end
