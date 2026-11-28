# Ultimate v143: QTE de lanzar superado: su hacha sale desde sus ojos hacia donde mira (ebl/x_throw). Ejecutor: jugador (lo llama el mod). Forzar: /function dke:ebl/q_t_ok con un hacha dke.ebx en el aire
scoreboard players operation $k dke.ebl = @s dke.ebl
tag @s add dke.ebl.ow
execute as @e[type=minecraft:item_display,tag=dke.ebx,tag=!dke.ebx.th] if score @s dke.ebl = $k dke.ebl run function dke:ebl/x_throw
tag @s remove dke.ebl.ow
