# Ultimate v148: al terminar el hacha, el dueno pierde la inmunidad (ebl/q_done). Ejecutor: hacha dke.ebx. Forzar: /function dke:force/ender_blade
# Ultimate v145: devuelve 1 (lo usa ebl/x_step). Ejecutor: hacha dke.ebx.th. Forzar: /function dke:ebl/q_t_ok
# Ultimate v143: el hacha lanzada no dio al dragon: se rompe en el aire. Ejecutor: hacha dke.ebx.th. Forzar: /function dke:ebl/x_break como el hacha
scoreboard players operation $k dke.ebx = @s dke.ebqi
execute as @a[tag=dke.ebq.p] if score @s dke.ebqi = $k dke.ebx run function dke:ebl/q_done
particle minecraft:reverse_portal ~ ~ ~ 0.6 0.6 0.6 0.1 30 force @a[distance=..96]
playsound minecraft:item.shield.break hostile @a[distance=..48] ~ ~ ~ 1.5 0.7
kill @s
return 1
