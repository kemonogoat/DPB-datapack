# DPB mod 1.0.69: parte de FURIOUS DRILL (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF7A1A, blanco -> 00E5FF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v200: explosion de la carga: golpe 7 (f1/cph) en 4x4 y magic fire en 4x4 (fdr/mc_fire), sin romper bloques / ejecutor: item_display dke.fdr.mc / forzar: /function dke:force/furious_drill
dpbvfx puff boom ~ ~ ~ 0 0 0 0 1 2.5 FFB070
dpbvfx puff soul ~ ~ ~ 1.5 0.6 1.5 0.05 90 1 3FD0FF
dpbvfx puff glow ~ ~ ~ 1.5 0.6 1.5 0 50 2.0 [0.902,0.431,0.0902]
playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 2 0.7
playsound minecraft:item.firecharge.use hostile @a[distance=..64] ~ ~ ~ 2 0.6
execute positioned ~-2 ~-2 ~-2 as @a[gamemode=!spectator,dx=3,dy=4,dz=3] run function dke:f1/cph {d:7}
function dke:vfx/burst {r:2,c:"[0.902,0.431,0.0902]"}
execute positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.lng","dke.lng.em"]}
execute positioned over motion_blocking run kill @e[type=minecraft:marker,tag=dke.lng.mk,distance=..6,limit=1,sort=nearest]
function dke:fdr/mc_fire
kill @s
