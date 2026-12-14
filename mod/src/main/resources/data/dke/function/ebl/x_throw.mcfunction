# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# Ultimate v145: teleport_duration 1. Ejecutor: hacha. Forzar: /function dke:ebl/q_t_ok
# Ultimate v143: lanza el hacha: la pone delante de los ojos del dueno con su rotacion; luego vuela recto (ebl/x_fly). Ejecutor: hacha dke.ebx (el dueno lleva dke.ebl.ow). Forzar: /function dke:ebl/q_t_ok como el jugador
execute at @p[tag=dke.ebl.ow] anchored eyes positioned ^ ^ ^1.5 rotated as @p[tag=dke.ebl.ow] run tp @s ~ ~ ~ ~ ~
tag @s remove dke.ebx.st
tag @s add dke.ebx.th
scoreboard players set @s dke.ebx 100
# Ultimate v145: interpolacion de 1 tick (va a 6 bloques por tick)
data merge entity @s {teleport_duration:1}
execute at @p[tag=dke.ebl.ow] run playsound minecraft:item.trident.throw player @a[distance=..32] ~ ~ ~ 2 0.6
execute at @p[tag=dke.ebl.ow] run playsound minecraft:entity.player.attack.sweep player @a[distance=..32] ~ ~ ~ 1.5 0.5
