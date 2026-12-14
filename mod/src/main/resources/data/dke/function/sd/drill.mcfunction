# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v133: se hunde a lo largo del eje inclinado; grieta cada tick. Antes v132: taladrado (400 ticks): se hunde 3 bloques, sonido de taladro y bloques rotos, chispas; grieta hacia el jugador cada 4 ticks; lanza bloques cada 8 ticks. Al acabar o con sd/stop (futuro QTE) termina. Ejecutor: global. Forzar: /function dke:force/soul_drill
# Ultimate v136: se hunde 14 bloques a lo largo del eje en los 20 s hasta desaparecer bajo el suelo. Forzar: /function dke:force/soul_drill
execute as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] at @s run tp @s ^ ^ ^0.035
# Ultimate v203: FURIOUS DRILL: espera de 3 s antes de la primera grieta ($kw); al acabar apunta la grieta al jugador (sd/k_reset) / ejecutor: global / forzar: /function dke:force/furious_drill
execute if score $kw dke.sd matches 1 run function dke:sd/k_reset
execute if score $kw dke.sd matches 1.. run scoreboard players remove $kw dke.sd 1
function dke:sd/crack
# Ultimate v201: FURIOUS DRILL: espera de 4 s antes del salto (fdr/jw_tick) / ejecutor: global / forzar: /function dke:force/furious_drill
execute if score $jw dke.sd matches 1.. run function dke:fdr/jw_tick
# Ultimate v200: FURIOUS DRILL: la grieta avanza 2 bloques por tick / forzar: /function dke:force/furious_drill
execute if score $fur dke.sd matches 1 run function dke:sd/crack
# Ultimate v135: calor, anillo giratorio en la punta, temblor, sonido de taladro propio en bucle (dke:fx.sd.drill) y pulso de potencia cada 3 s. Forzar: /function dke:force/soul_drill
function dke:sd/heat
scoreboard players operation $m dke.sd = $fb dke.sd
scoreboard players operation $m dke.sd %= $10 dke.sd
execute if score $m dke.sd matches 0 at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/rg_0
execute if score $m dke.sd matches 1 at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/rg_1
execute if score $m dke.sd matches 2 at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/rg_2
execute if score $m dke.sd matches 3 at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/rg_3
execute if score $m dke.sd matches 4 at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/rg_4
execute if score $m dke.sd matches 5 at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/rg_5
execute if score $m dke.sd matches 6 at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/rg_6
execute if score $m dke.sd matches 7 at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/rg_7
execute if score $m dke.sd matches 8 at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/rg_8
execute if score $m dke.sd matches 9 at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/rg_9
scoreboard players operation $m dke.sd = $t dke.sd
scoreboard players operation $m dke.sd %= $6 dke.sd
execute if score $m dke.sd matches 0 at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run function dke:sd/quake
scoreboard players operation $m dke.sd = $t dke.sd
scoreboard players operation $m dke.sd %= $40 dke.sd
execute if score $m dke.sd matches 1 at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run playsound dke:fx.sd.drill hostile @a[distance=..64] ~ ~ ~ 2 1
scoreboard players operation $m dke.sd = $t dke.sd
scoreboard players operation $m dke.sd %= $60 dke.sd
execute if score $m dke.sd matches 30 run function dke:sd/pulse
execute if score $pul dke.sd matches 1.. run scoreboard players remove $pul dke.sd 1
scoreboard players operation $m dke.sd = $t dke.sd
scoreboard players operation $m dke.sd %= $4 dke.sd
execute if score $m dke.sd matches 1 run function dke:sd/snd
execute if score $m dke.sd matches 3 run function dke:sd/snd
scoreboard players operation $m dke.sd = $t dke.sd
scoreboard players operation $m dke.sd %= $8 dke.sd
execute if score $m dke.sd matches 2 at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run function dke:sd/throw
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run dpbvfx puff shard ~ ~0.3 ~ 0.6 0.1 0.6 0.25 6 1 00343A
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run dpbvfx puff soul ~ ~0.6 ~ 1 0.3 1 0.02 1 0.8 3FD0FF
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run dpbvfx puff spark ~ ~0.4 ~ 0.6 0.1 0.6 0.4 3 1 FFF2B0
execute if score $t dke.sd matches 400.. run function dke:sd/stop
# Ultimate v193: terremoto agudo (dke:fx.earthquake, pitch 1.4, 11 s a 1.4 = ~8 s) en bucle mientras taladra / ejecutor: global / forzar: /function dke:force/soul_drill
scoreboard players operation $m dke.sd = $t dke.sd
scoreboard players operation $m dke.sd %= $160 dke.sd
execute if score $m dke.sd matches 1 at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run playsound dke:fx.earthquake hostile @a[distance=..96] ~ ~ ~ 1 1.4
