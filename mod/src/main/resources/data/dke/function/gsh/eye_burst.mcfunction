# DPB mod 1.0.69: parte de GRAVITY-SHOCK (Prime)
# Ultimate v113: impacto del ojo de GRAVITY-SHOCK: explosion pequena de color. Ejecutor: ojo, al impactar (desde eye_projectile_hit). Forzar: /function dke:force/gravity_shock
$particle minecraft:dust{color:$(rc),scale:1.6} ~ ~ ~ 0.6 0.6 0.6 0 20 force @a[distance=..128]
particle minecraft:end_rod ~ ~ ~ 0 0 0 0.25 12 force @a[distance=..128]
particle minecraft:wax_off ~ ~ ~ 0.6 0.6 0.6 0 6 force @a[distance=..128]
