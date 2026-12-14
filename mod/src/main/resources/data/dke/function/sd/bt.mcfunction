# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# Ultimate v133: coloca un bloque de la piramide en su fotograma (macro con su id). Ejecutor: bloque dke.sd.b. Forzar: /function dke:force/soul_drill
execute store result storage dke:sd b.i int 1 run scoreboard players get @s dke.sdi
function dke:sd/bt_m with storage dke:sd b
