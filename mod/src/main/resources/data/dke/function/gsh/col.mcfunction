# DPB mod 1.0.69: parte de GRAVITY-SHOCK (Prime)
# Ultimate v113: columna bajo el jugador mientras sube (it 1..20): end_rod + dust $(rc). Ejecutor: jugador. Forzar: /function dke:force/gravity_shock
particle minecraft:end_rod ~ ~-0.6 ~ 0.25 0.6 0.25 0 2 force @a[distance=..128]
$particle minecraft:dust{color:$(rc),scale:1.2} ~ ~-1 ~ 0.3 0.8 0.3 0 3 force @a[distance=..128]
