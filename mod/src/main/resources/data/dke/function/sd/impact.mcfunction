# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v133: impacto en diagonal: el end stone bajo la punta (radio 4) se vuelve obsidiana, estallido y marcadores dke.sd.g / dke.sd.k; el dragon queda libre. Ejecutor: global. Forzar: /function dke:force/soul_drill
scoreboard players set $ok dke.sd 1
scoreboard players set $ph dke.sd 3
# Ultimate v203: FURIOUS DRILL: la primera grieta tras clavarse sale a los 3 s ($kw dke.sd 60, cuenta en sd/drill) / ejecutor: global / forzar: /function dke:force/furious_drill
execute if score $fur dke.sd matches 1 run scoreboard players set $kw dke.sd 60
scoreboard players set $t dke.sd 0
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] positioned ^ ^ ^12.9 positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.sd.g"]}
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.sd.k"]}
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~4 ~-1 ~1 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~4 ~-1 ~0 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~4 ~-1 ~-1 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~3 ~-1 ~2 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~3 ~-1 ~1 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~3 ~-1 ~0 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~3 ~-1 ~-1 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~3 ~-1 ~-2 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~2 ~-1 ~3 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~2 ~-1 ~2 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~2 ~-1 ~1 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~2 ~-1 ~0 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~2 ~-1 ~-1 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~2 ~-1 ~-2 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~2 ~-1 ~-3 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~1 ~-1 ~4 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~1 ~-1 ~3 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~1 ~-1 ~2 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~1 ~-1 ~1 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~1 ~-1 ~0 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~1 ~-1 ~-1 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~1 ~-1 ~-2 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~1 ~-1 ~-3 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~1 ~-1 ~-4 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~0 ~-1 ~4 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~0 ~-1 ~3 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~0 ~-1 ~2 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~0 ~-1 ~1 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~0 ~-1 ~0 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~0 ~-1 ~-1 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~0 ~-1 ~-2 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~0 ~-1 ~-3 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~0 ~-1 ~-4 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~-1 ~-1 ~4 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~-1 ~-1 ~3 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~-1 ~-1 ~2 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~-1 ~-1 ~1 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~-1 ~-1 ~0 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~-1 ~-1 ~-1 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~-1 ~-1 ~-2 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~-1 ~-1 ~-3 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~-1 ~-1 ~-4 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~-2 ~-1 ~3 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~-2 ~-1 ~2 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~-2 ~-1 ~1 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~-2 ~-1 ~0 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~-2 ~-1 ~-1 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~-2 ~-1 ~-2 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~-2 ~-1 ~-3 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~-3 ~-1 ~2 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~-3 ~-1 ~1 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~-3 ~-1 ~0 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~-3 ~-1 ~-1 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~-3 ~-1 ~-2 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~-4 ~-1 ~1 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~-4 ~-1 ~0 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] positioned ~-4 ~-1 ~-1 align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/ob
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run dpbvfx puff boom ~ ~0.5 ~ 0 0 0 0 1 2.5 FFB070
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run dpbvfx puff shard ~ ~0.5 ~ 2 0.5 2 0.3 120 1 00343A
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run dpbvfx puff soul ~ ~0.5 ~ 0 0 0 0.4 80 1 3FD0FF
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run playsound minecraft:block.anvil.land hostile @a[distance=..96] ~ ~ ~ 3 0.5
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run playsound minecraft:entity.generic.explode hostile @a[distance=..96] ~ ~ ~ 3 0.6
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run playsound minecraft:block.respawn_anchor.deplete hostile @a[distance=..96] ~ ~ ~ 3 0.5
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] as @a[distance=..5,gamemode=!spectator] run damage @s 12 minecraft:falling_block
function dke:sd/k_reset
execute as @e[type=minecraft:ender_dragon,tag=dke.sd.mark] run tag @s remove trueEnding_inattack
