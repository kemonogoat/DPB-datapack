# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# Ultimate v150: borra el hacha clavada con su texto y su interaccion (mismo dke.ebqi). Ejecutor: item_display dke.ebq. Forzar: /function dke:ebl/q_rm como el hacha
scoreboard players operation $k dke.ebx = @s dke.ebqi
execute as @e[tag=dke.ebq.txt] if score @s dke.ebqi = $k dke.ebx run kill @s
execute as @e[tag=dke.ebq.int] if score @s dke.ebqi = $k dke.ebx run kill @s
kill @s
