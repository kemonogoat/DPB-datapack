# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v148: al terminar el hacha, el dueno pierde la inmunidad (ebl/q_done). Ejecutor: hacha dke.ebx. Forzar: /function dke:force/ender_blade
# Ultimate v145: devuelve 1 (lo usa ebl/x_step). Ejecutor: hacha dke.ebx.th. Forzar: /function dke:ebl/q_t_ok
# Ultimate v143: el hacha lanzada no dio al dragon: se rompe en el aire. Ejecutor: hacha dke.ebx.th. Forzar: /function dke:ebl/x_break como el hacha
scoreboard players operation $k dke.ebx = @s dke.ebqi
execute as @a[tag=dke.ebq.p] if score @s dke.ebqi = $k dke.ebx run function dke:ebl/q_done
dpbvfx shape portal 1 0 00E5FF 0,0,0,0.6,0.6,0.6,0.1,30
playsound minecraft:item.shield.break hostile @a[distance=..48] ~ ~ ~ 1.5 0.7
kill @s
return 1
