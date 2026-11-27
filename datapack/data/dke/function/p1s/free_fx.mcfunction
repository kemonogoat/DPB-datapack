# Ultimate v95: animacion de particulas de la liberacion mientras suena la intro (cp_break_intro, pausa pz de 72 ticks): 1-20 la energia se concentra en el dragon (portal + anillo que se cierra); 20 estallido; 20-50 ondas expansivas (a la altura del dragon y en el suelo) y helice de luz que sube; 50 segundo estallido; 50-72 lluvia de chispas. Ejecutor: dragon, en su posicion (desde pz/hold). Forzar: liberar al dragon (Chaos Prison a 512 HP)
scoreboard players operation $fxt dke.p1s = $pzt dke.compat
# valores de la animacion (en decimas): radio que se cierra, radio que se abre, altura y angulo de la helice
scoreboard players set $fx1 dke.p1s 20
scoreboard players operation $fx1 dke.p1s -= $fxt dke.p1s
scoreboard players operation $fx1 dke.p1s *= $6 dke.p1s
scoreboard players operation $fx2 dke.p1s = $fxt dke.p1s
scoreboard players remove $fx2 dke.p1s 20
scoreboard players operation $fx3 dke.p1s = $fx2 dke.p1s
scoreboard players operation $fx2 dke.p1s *= $15 dke.p1s
scoreboard players operation $fx3 dke.p1s *= $8 dke.p1s
scoreboard players remove $fx3 dke.p1s 120
scoreboard players operation $fx4 dke.p1s = $fxt dke.p1s
scoreboard players operation $fx4 dke.p1s *= $18 dke.p1s
execute store result storage dke:p1s fx.c double 0.1 run scoreboard players get $fx1 dke.p1s
execute store result storage dke:p1s fx.o double 0.1 run scoreboard players get $fx2 dke.p1s
execute store result storage dke:p1s fx.h double 0.1 run scoreboard players get $fx3 dke.p1s
execute store result storage dke:p1s fx.a int 1 run scoreboard players get $fx4 dke.p1s
# 1-20: concentracion
execute if score $fxt dke.p1s matches 1..19 run particle minecraft:portal ~ ~ ~ 7 7 7 1.4 70 force @a[distance=..110]
execute if score $fxt dke.p1s matches 1..19 run particle minecraft:reverse_portal ~ ~ ~ 0.6 0.6 0.6 0.02 10 force @a[distance=..110]
execute if score $fxt dke.p1s matches 1..19 run function dke:p1s/free_fx_m with storage dke:p1s fx
# 20: estallido
execute if score $fxt dke.p1s matches 20 run particle minecraft:explosion_emitter ~ ~ ~ 0 0 0 0 1 force @a[distance=..110]
execute if score $fxt dke.p1s matches 20 run particle minecraft:sonic_boom ~ ~ ~ 1.5 1.5 1.5 0 6 force @a[distance=..110]
execute if score $fxt dke.p1s matches 20 run particle minecraft:end_rod ~ ~ ~ 0 0 0 0.7 300 force @a[distance=..110]
execute if score $fxt dke.p1s matches 20 run particle minecraft:dragon_breath ~ ~ ~ 0 0 0 0.35 200 force @a[distance=..110]
# 20-50: ondas y helice
execute if score $fxt dke.p1s matches 20..50 run function dke:p1s/free_fx_w with storage dke:p1s fx
execute if score $fxt dke.p1s matches 20..72 run particle minecraft:end_rod ~ ~6 ~ 0.25 14 0.25 0 12 force @a[distance=..110]
# 50: segundo estallido
execute if score $fxt dke.p1s matches 50 run particle minecraft:explosion_emitter ~ ~ ~ 2 2 2 0 3 force @a[distance=..110]
execute if score $fxt dke.p1s matches 50 run particle minecraft:end_rod ~ ~ ~ 0 0 0 1.0 350 force @a[distance=..110]
execute if score $fxt dke.p1s matches 50 run particle minecraft:witch ~ ~ ~ 4 4 4 0.5 150 force @a[distance=..110]
# 50-72: lluvia de chispas sobre la isla
execute if score $fxt dke.p1s matches 50..72 run particle minecraft:end_rod ~ ~18 ~ 28 3 28 0.02 40 force @a[distance=..110]
execute if score $fxt dke.p1s matches 50..72 run particle minecraft:dust{color:[0.75,0.3,1.0],scale:1.8} ~ ~14 ~ 28 4 28 0 30 force @a[distance=..110]
