# Ultimate v148: QTE del tajo sorpresa (clic izquierdo 0,5 s) al dueno del hacha voladora + aviso sonoro. Ejecutor: hacha dke.ebx. Forzar: /function dke:force/ender_blade, dejar que el hacha se clave y acercarse
scoreboard players operation $k dke.ebx = @s dke.ebqi
execute as @a[tag=dke.ebq.p] if score @s dke.ebqi = $k dke.ebx at @s run playsound dke:fx.ebl.swing hostile @s ~ ~ ~ 2 0.8
execute if score $qte dke.compat matches 1 as @a[tag=dke.ebq.p] if score @s dke.ebqi = $k dke.ebx run function dke:qte/play {id:"dke_ebl_s"}
