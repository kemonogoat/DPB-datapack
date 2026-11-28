# Ultimate v148: W completada: el hacha sale del suelo, sube y cae (ebl/x_start en C). Ejecutor: jugador (lo llama el mod). Forzar: /function dke:force/ender_blade, dejar que el hacha se clave y acercarse
scoreboard players operation $k dke.ebx = @s dke.ebqi
scoreboard players reset @s dke.ebqt
execute as @e[type=minecraft:item_display,tag=dke.ebq] if score @s dke.ebqi = $k dke.ebx at @s positioned ~-3.75 ~-4.74 ~ run function dke:ebl/x_start
