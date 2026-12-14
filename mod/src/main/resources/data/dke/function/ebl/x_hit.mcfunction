# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v148: dueno por dke.ebqi y al terminar le quita la inmunidad (ebl/q_done). Ejecutor: hacha dke.ebx.th. Forzar: /function dke:ebl/q_t_ok
# Ultimate v145: devuelve 1 (lo usa ebl/x_step). Ejecutor: hacha dke.ebx.th. Forzar: /function dke:ebl/q_t_ok
# Ultimate v143: el hacha lanzada da al dragon: 40 HP exactos (damage del dueno; si el dragon no es invulnerable y quito menos, se completa con Health, minimo 1). Ejecutor: hacha dke.ebx.th. Forzar: /function dke:ebl/q_t_ok mirando al dragon
scoreboard players operation $k dke.ebx = @s dke.ebqi
execute as @a[tag=dke.ebq.p] if score @s dke.ebqi = $k dke.ebx run tag @s add dke.ebl.ow
execute as @n[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon] run function dke:ebl/x_dmg
execute as @a[tag=dke.ebl.ow] run function dke:ebl/q_done
tag @a remove dke.ebl.ow
playsound dke:ebl.axe_impact hostile @a[distance=..128] ~ ~ ~ 4 1.2
playsound minecraft:entity.generic.explode hostile @a[distance=..128] ~ ~ ~ 3 0.7
dpbvfx puff boom ~ ~ ~ 0 0 0 0 1 2.5 FFB070
dpbvfx shape spark 1 0 A0E8FF 0,0,0,1.5,1.5,1.5,1,60
dpbvfx puff flash ~ ~ ~ 0 0 0 0 1 1 FFA96A
kill @s
return 1
