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
particle minecraft:explosion_emitter ~ ~ ~ 0 0 0 0 1 force @a[distance=..128]
particle minecraft:electric_spark ~ ~ ~ 1.5 1.5 1.5 1 60 force @a[distance=..128]
particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force @a[distance=..128]
kill @s
return 1
