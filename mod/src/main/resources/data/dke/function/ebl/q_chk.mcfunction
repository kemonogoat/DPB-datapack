# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# Ultimate v148: seguridad: si el jugador del QTE ya no tiene hacha enlazada (clavada o voladora), se le quita la inmunidad (ebl/q_done). Ejecutor: jugador con dke.ebq.p. Forzar: /function dke:force/ender_blade, dejar que el hacha se clave y acercarse
scoreboard players operation $k dke.ebx = @s dke.ebqi
execute as @e[type=minecraft:item_display,tag=dke.ebqx] if score @s dke.ebqi = $k dke.ebx run return 1
function dke:ebl/q_done
