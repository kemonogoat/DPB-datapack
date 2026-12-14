# DPB mod 1.0.69: parte de GRAVITY-SHOCK (Prime)
# Ultimate v113: carga del cristal antes de disparar el ojo (10 ticks): particulas que convergen y destello final. Ejecutor: cristal dke.gs.ec. Forzar: /function dke:force/gravity_shock
particle minecraft:portal ~ ~1.5 ~ 1.5 1.5 1.5 0.7 6 force @a[distance=..128]
$particle minecraft:dust{color:$(rc),scale:1.3} ~ ~1.5 ~ 0.8 0.8 0.8 0 3 force @a[distance=..128]
execute if score $me dke.gs matches 29 run particle minecraft:flash ~ ~1.5 ~ 0 0 0 0 1 force @a[distance=..128]
