# DPB mod 1.0.69: parte de GRAVITY-SHOCK (Prime)
# Ultimate v113: jugador lanzado por la levitacion: sonido fx.gs.lift, anillo de dust $(rc) en sus pies y rayo de gateway bajo el. Ejecutor: jugador. Forzar: /function dke:force/gravity_shock
playsound dke:fx.gs.lift hostile @a[distance=..32] ~ ~ ~ 2.5 1
$particle minecraft:dust{color:$(rc),scale:1.5} ~0.00 ~0.1 ~1.30 0 0 0 0 1 force @a[distance=..128]
$particle minecraft:dust{color:$(rc),scale:1.5} ~0.50 ~0.1 ~1.20 0 0 0 0 1 force @a[distance=..128]
$particle minecraft:dust{color:$(rc),scale:1.5} ~0.92 ~0.1 ~0.92 0 0 0 0 1 force @a[distance=..128]
$particle minecraft:dust{color:$(rc),scale:1.5} ~1.20 ~0.1 ~0.50 0 0 0 0 1 force @a[distance=..128]
$particle minecraft:dust{color:$(rc),scale:1.5} ~1.30 ~0.1 ~0.00 0 0 0 0 1 force @a[distance=..128]
$particle minecraft:dust{color:$(rc),scale:1.5} ~1.20 ~0.1 ~-0.50 0 0 0 0 1 force @a[distance=..128]
$particle minecraft:dust{color:$(rc),scale:1.5} ~0.92 ~0.1 ~-0.92 0 0 0 0 1 force @a[distance=..128]
$particle minecraft:dust{color:$(rc),scale:1.5} ~0.50 ~0.1 ~-1.20 0 0 0 0 1 force @a[distance=..128]
$particle minecraft:dust{color:$(rc),scale:1.5} ~0.00 ~0.1 ~-1.30 0 0 0 0 1 force @a[distance=..128]
$particle minecraft:dust{color:$(rc),scale:1.5} ~-0.50 ~0.1 ~-1.20 0 0 0 0 1 force @a[distance=..128]
$particle minecraft:dust{color:$(rc),scale:1.5} ~-0.92 ~0.1 ~-0.92 0 0 0 0 1 force @a[distance=..128]
$particle minecraft:dust{color:$(rc),scale:1.5} ~-1.20 ~0.1 ~-0.50 0 0 0 0 1 force @a[distance=..128]
$particle minecraft:dust{color:$(rc),scale:1.5} ~-1.30 ~0.1 ~-0.00 0 0 0 0 1 force @a[distance=..128]
$particle minecraft:dust{color:$(rc),scale:1.5} ~-1.20 ~0.1 ~0.50 0 0 0 0 1 force @a[distance=..128]
$particle minecraft:dust{color:$(rc),scale:1.5} ~-0.92 ~0.1 ~0.92 0 0 0 0 1 force @a[distance=..128]
$particle minecraft:dust{color:$(rc),scale:1.5} ~-0.50 ~0.1 ~1.20 0 0 0 0 1 force @a[distance=..128]
execute positioned over motion_blocking run function dke:dvx/gw_start
