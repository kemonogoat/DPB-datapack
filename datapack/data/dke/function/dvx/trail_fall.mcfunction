# Ultimate v108: estela vertical al caer: end_rod + dust $(tc). Ejecutor: dragon o senuelo. Forzar: /function dke:force/dive_combo
particle minecraft:end_rod ~ ~2 ~ 1 2.5 1 0.02 2 force @a[distance=..128]
$particle minecraft:dust{color:$(tc),scale:2.2} ~ ~3 ~ 1.5 3 1.5 0 4 force @a[distance=..128]
