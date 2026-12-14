# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# Ultimate v148: el tajo sorpresa llega al dueno: bloqueado (dke.ebq.b) = espada expulsada (ebl/blk_l) + chispas; fallado = ebl/x_cut. Ejecutor: hacha dke.ebx. Forzar: /function dke:force/ender_blade, dejar que el hacha se clave y acercarse
scoreboard players operation $k dke.ebx = @s dke.ebqi
tag @s add dke.ebx.cur
execute as @a[tag=dke.ebq.p,tag=dke.ebq.b] if score @s dke.ebqi = $k dke.ebx at @s run function dke:ebl/parry_fx
execute as @a[tag=dke.ebq.p,tag=dke.ebq.b] if score @s dke.ebqi = $k dke.ebx at @s positioned ~ ~1 ~ run function dke:ebl/blk_l
execute as @a[tag=dke.ebq.p,tag=!dke.ebq.b] if score @s dke.ebqi = $k dke.ebx at @s run function dke:ebl/x_cut
tag @s remove dke.ebx.cur
