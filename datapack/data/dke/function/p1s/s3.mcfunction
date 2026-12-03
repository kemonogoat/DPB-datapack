# Ultimate v189: etapa 3 = intro de Chaos Prison (211 ticks): 1 centro de la figura + el ojo sube + estrella y eco caen (cpi_start) | 20-210 figura vertical (cf_draw) | 46/50 trims con glow | 40 tema con fade in, el ojo baja al centro y empieza la orbita horizontal (cpi_mid, sp_step 40-199) | 100-130 llaves (key_*) | 180-195 trims al ojo (tr_*) | 200 estrella y eco al ojo (orb_go) | 211 chocan: golpe cp_intro y empieza Chaos Prison con el gateway (cpi_end) / ejecutor: servidor (p1s/tick) / forzar: function dke:force/cp_intro
scoreboard players add $p1i dke.p1s 1
execute if score $p1i dke.p1s matches 1 run function dke:p1s/cpi_start
execute if score $p1i dke.p1s matches 1..40 run function dke:p1s/rl_fx
execute if score $p1i dke.p1s matches 200..211 run function dke:p1s/rl_fx
execute if score $p1i dke.p1s matches 20..210 as @e[type=minecraft:marker,tag=dke.cpc,limit=1] at @s rotated as @s run function dke:p1s/cf_draw
execute if score $p1i dke.p1s matches 40 run function dke:p1s/cpi_mid
execute if score $p1i dke.p1s matches 40..199 run function dke:p1s/sp_step
execute if score $p1i dke.p1s matches 46 as @e[type=minecraft:marker,tag=dke.cpc,limit=1] at @s rotated as @s run function dke:p1s/cf/trims_sq
execute if score $p1i dke.p1s matches 50 as @e[type=minecraft:marker,tag=dke.cpc,limit=1] at @s rotated as @s run function dke:p1s/cf/trims_di
execute if score $p1i dke.p1s matches 100 as @e[type=minecraft:marker,tag=dke.cpc,limit=1] at @s rotated as @s run function dke:p1s/key_spawn
execute if score $p1i dke.p1s matches 104 run function dke:p1s/key_go
execute if score $p1i dke.p1s matches 100..129 run function dke:p1s/key_fx
execute if score $p1i dke.p1s matches 130 run function dke:p1s/key_end
execute if score $p1i dke.p1s matches 180 run function dke:p1s/tr_go
execute if score $p1i dke.p1s matches 180..194 as @e[type=minecraft:item_display,tag=dke.cptr] at @s run particle minecraft:end_rod ~ ~ ~ 0.1 0.1 0.1 0.01 1 force @a[distance=..200]
execute if score $p1i dke.p1s matches 195 run function dke:p1s/tr_end
execute if score $p1i dke.p1s matches 200 run function dke:p1s/orb_go
execute as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] at @s run function dke:p1s/eye_fx
execute if score $p1i dke.p1s matches 211.. run function dke:p1s/cpi_end
