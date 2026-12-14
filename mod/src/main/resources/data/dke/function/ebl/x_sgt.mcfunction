# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# Ultimate v152: espada del tajo sorpresa crece girando junto al dueno (ticks 9..17 del hacha). Ejecutor: hacha dke.ebx. Forzar: /function dke:force/ender_blade
scoreboard players operation $k dke.ebx = @s dke.ebqi
scoreboard players operation $f dke.ebx = @s dke.ebx
scoreboard players remove $f dke.ebx 8
execute as @a[tag=dke.ebq.p] if score @s dke.ebqi = $k dke.ebx at @s positioned ~ ~1 ~ run function dke:ebl/sg_tick
