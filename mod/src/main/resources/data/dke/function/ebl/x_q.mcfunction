# Ultimate v148: QTE de lanzar el hacha (clic izquierdo 0,5 s) al dueno, solo si bloqueo el tajo sorpresa. Ejecutor: hacha dke.ebx. Forzar: /function dke:force/ender_blade, dejar que el hacha se clave y acercarse
scoreboard players operation $k dke.ebx = @s dke.ebqi
execute if score $qte dke.compat matches 1 as @a[tag=dke.ebq.p,tag=dke.ebq.b] if score @s dke.ebqi = $k dke.ebx run function dke:qte/play {id:"dke_ebl_t"}
