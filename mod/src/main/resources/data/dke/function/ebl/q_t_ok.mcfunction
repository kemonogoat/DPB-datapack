# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# Ultimate v148: QTE de lanzar superado: su hacha sale desde sus ojos hacia donde mira (ebl/x_throw). Enlace por dke.ebqi. Ejecutor: jugador (lo llama el mod). Forzar: /function dke:force/ender_blade, dejar que el hacha se clave y acercarse
execute unless entity @s[tag=dke.ebq.p,tag=dke.ebq.b] run return 0
scoreboard players operation $k dke.ebx = @s dke.ebqi
tag @s add dke.ebl.ow
execute as @e[type=minecraft:item_display,tag=dke.ebx,tag=!dke.ebx.th,tag=!dke.ebx.nt] if score @s dke.ebqi = $k dke.ebx run function dke:ebl/x_throw
tag @s remove dke.ebl.ow
