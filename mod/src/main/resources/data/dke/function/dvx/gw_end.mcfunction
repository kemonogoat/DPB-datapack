# DPB mod 1.0.69: parte de DIVE COMBO (Prime)
# Ultimate v112: quita el end_gateway: devuelve el bloque guardado en el hueco $(i) y vacia el hueco. Ejecutor: marcador dke.dvgw. Forzar: /function dke:force/dive_combo
$clone $(i) 2 0 $(i) 2 0 ~ ~ ~ replace
$setblock $(i) 2 0 minecraft:air
kill @s
