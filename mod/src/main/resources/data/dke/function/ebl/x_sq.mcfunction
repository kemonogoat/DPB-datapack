# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.31: QTE propio del mod (/dpbqte) en vez de qte_engine; clic izquierdo 10 ticks (0,5 s) para el tajo sorpresa. Ejecutor: el de siempre. Forzar: /function dke:force/ender_blade
# Ultimate v152: ademas aparece la espada pequena que crece girando junto al jugador (ebl/sg_l). Ejecutor: hacha dke.ebx. Forzar: /function dke:force/ender_blade
# Ultimate v148: QTE del tajo sorpresa (clic izquierdo 0,5 s) al dueno del hacha voladora + aviso sonoro. Ejecutor: hacha dke.ebx. Forzar: /function dke:force/ender_blade, dejar que el hacha se clave y acercarse
scoreboard players operation $k dke.ebx = @s dke.ebqi
execute as @a[tag=dke.ebq.p] if score @s dke.ebqi = $k dke.ebx at @s run playsound dke:fx.ebl.swing hostile @s ~ ~ ~ 2 0.8
execute if score $qte dke.compat matches 1 as @a[tag=dke.ebq.p] if score @s dke.ebqi = $k dke.ebx run dpbqte play @s press mouse.left 10 0 dke:ebl/q_s_ok dke:ebl/q_fail
execute as @a[tag=dke.ebq.p] if score @s dke.ebqi = $k dke.ebx at @s positioned ~ ~1 ~ run function dke:ebl/sg_l
