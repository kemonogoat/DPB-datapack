# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# Ultimate v153: el hacha clavada ya esta en C (sin desfase -3,75 -4,74). Ejecutor: ver abajo. Forzar: /function dke:force/ender_blade
# Ultimate v151: solo vale si sigue en el QTE (tras el castigo se ignora) y para la cuenta de 4 s. Ejecutor: jugador (lo llama el mod). Forzar: /function dke:force/ender_blade y clic derecho al hacha
# Ultimate v148: W completada: el hacha sale del suelo, sube y cae (ebl/x_start en C). Ejecutor: jugador (lo llama el mod). Forzar: /function dke:force/ender_blade, dejar que el hacha se clave y acercarse
execute unless entity @s[tag=dke.ebq.p] run return 0
scoreboard players reset @s dke.ebqw
scoreboard players operation $k dke.ebx = @s dke.ebqi
scoreboard players reset @s dke.ebqt
execute as @e[type=minecraft:item_display,tag=dke.ebq] if score @s dke.ebqi = $k dke.ebx at @s run function dke:ebl/x_start
