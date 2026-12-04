# Ultimate v192: llaves: aparecen (100), bajan lento 2 bloques con remolino (101-149, key_down/key_sw), van al ojo (150-169) y desaparecen (170). Ultimate v191: temblor 211-232 (cpi_shake), figura x2.5, explosion al empezar Chaos Prison (cpx_tick). Ultimate v190: etapa 3 = intro de Chaos Prison (233 ticks): 1 centro de la figura + el ojo sube + estrella y eco caen (cpi_start) | 20-232 figura vertical x2 (cf_draw) | 46/50 trims con glow | 40 tema con fade in, el ojo baja al centro, orbita horizontal 40-210 | 100-130 llaves (key_*) | 190-205 trims al ojo (tr_*) | 211 PAUSA: estrella y eco quietos con glow + golpe cp_intro (cpi_pause) | 231 van al ojo (orb_go, 2 ticks) | 233 chocan y empieza Chaos Prison con el gateway (cpi_end) / ejecutor: servidor (p1s/tick) / forzar: function dke:force/cp_intro
scoreboard players add $p1i dke.p1s 1
execute if score $p1i dke.p1s matches 1 run function dke:p1s/cpi_start
execute if score $p1i dke.p1s matches 1..40 run function dke:p1s/rl_fx
execute if score $p1i dke.p1s matches 231..233 run function dke:p1s/rl_fx
execute if score $p1i dke.p1s matches 20..232 as @e[type=minecraft:marker,tag=dke.cpc,limit=1] at @s rotated as @s run function dke:p1s/cf_draw
execute if score $p1i dke.p1s matches 40 run function dke:p1s/cpi_mid
execute if score $p1i dke.p1s matches 40..210 run function dke:p1s/sp_step
execute if score $p1i dke.p1s matches 46 as @e[type=minecraft:marker,tag=dke.cpc,limit=1] at @s rotated as @s run function dke:p1s/cf/trims_sq
execute if score $p1i dke.p1s matches 50 as @e[type=minecraft:marker,tag=dke.cpc,limit=1] at @s rotated as @s run function dke:p1s/cf/trims_di
execute if score $p1i dke.p1s matches 100 as @e[type=minecraft:marker,tag=dke.cpc,limit=1] at @s rotated as @s run function dke:p1s/key_spawn
execute if score $p1i dke.p1s matches 101 run function dke:p1s/key_down
execute if score $p1i dke.p1s matches 150 run function dke:p1s/key_go
execute if score $p1i dke.p1s matches 100..169 run function dke:p1s/key_fx
execute if score $p1i dke.p1s matches 170 run function dke:p1s/key_end
execute if score $p1i dke.p1s matches 190 run function dke:p1s/tr_go
execute if score $p1i dke.p1s matches 190..204 as @e[type=minecraft:item_display,tag=dke.cptr] at @s run particle minecraft:end_rod ~ ~ ~ 0.1 0.1 0.1 0.01 1 force @a[distance=..200]
execute if score $p1i dke.p1s matches 205 run function dke:p1s/tr_end
execute if score $p1i dke.p1s matches 211 run function dke:p1s/cpi_pause
execute if score $p1i dke.p1s matches 211..232 run function dke:p1s/cpi_shake
execute if score $p1i dke.p1s matches 231 run function dke:p1s/orb_go
execute as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] at @s run function dke:p1s/eye_fx
execute if score $p1i dke.p1s matches 233.. run function dke:p1s/cpi_end
