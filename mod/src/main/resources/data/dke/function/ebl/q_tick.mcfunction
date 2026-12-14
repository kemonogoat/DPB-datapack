# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# Ultimate v151: cuenta de 4 s para sacar el hacha (ebl/q_wtime). Ejecutor: global. Forzar: /function dke:force/ender_blade y clic derecho al hacha
execute as @a[tag=dke.ebq.p,scores={dke.ebqw=1..}] at @s run function dke:ebl/q_wtime
# Ultimate v148: QTE del hacha clavada: hachas esperando (ebl/q_axe), reintentos de la W (ebl/q_wt) y seguridad (ebl/q_chk quita la inmunidad si ya no hay hacha). Ejecutor: global. Forzar: /function dke:force/ender_blade, dejar que el hacha se clave y acercarse
execute as @e[type=minecraft:item_display,tag=dke.ebq] at @s run function dke:ebl/q_axe
execute as @a[scores={dke.ebqt=1..}] at @s run function dke:ebl/q_wt
execute as @a[tag=dke.ebq.p] run function dke:ebl/q_chk
