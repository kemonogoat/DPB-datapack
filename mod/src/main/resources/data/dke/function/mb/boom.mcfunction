# DPB mod 1.0.69: parte de METEOR BURST (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF7A1A, blanco -> 00E5FF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v90: explosion de la magical fire charge: golpe 7 (f1/cph) en un area de 5x5 y la deja cubierta de magic fire (illagerinvasion:magic_fire, mb/fire). Ejecutor: carga lanzada. Forzar: /function dke:force/meteor_burst
dpbvfx puff boom ~ ~ ~ 0 0 0 0 1 2.5 FFB070
dpbvfx shape soul 1 0 3FD0FF 0,0,0,2,0.6,2,0.05,120
dpbvfx shape glow 2.0 0 [0.902,0.431,0.0902] 0,0,0,2,0.6,2,0,60
playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 2 0.7
playsound minecraft:item.firecharge.use hostile @a[distance=..64] ~ ~ ~ 2 0.6
execute positioned ~-2.5 ~-2 ~-2.5 as @a[gamemode=!spectator,dx=4,dy=4,dz=4] run function dke:f1/cph {d:7}
# Ultimate v120: crater con brasas (dke.lng.em) y estallido. Forzar: /function dke:force/meteor_burst
function dke:vfx/burst {r:3,c:"[0.902,0.431,0.0902]"}
execute positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.lng","dke.lng.em"]}
execute positioned over motion_blocking run kill @e[type=minecraft:marker,tag=dke.lng.mk,distance=..6,limit=1,sort=nearest]
function dke:mb/fire
kill @s
