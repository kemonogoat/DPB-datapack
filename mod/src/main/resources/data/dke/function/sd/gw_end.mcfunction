# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# Ultimate v133: quita el gateway: devuelve el bloque del hueco $(i). Ejecutor: marcador dke.sd.gw. Forzar: /function dke:force/soul_drill
$clone $(i) 2 1 $(i) 2 1 ~ ~ ~ replace
$setblock $(i) 2 1 minecraft:air
kill @s
