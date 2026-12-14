# DPB mod 1.0.69: parte de TOWERTRIDENT (Prime)
# Ultimate v119: estela del tridente en vuelo: dust $(c)/$(h) y chispa. Ejecutor: tridente. Forzar: /function dke:force/towertrident
$particle minecraft:dust{color:$(c),scale:1.5} ~ ~ ~ 0.1 0.1 0.1 0 3 force @a[distance=..160]
$particle minecraft:dust{color:$(h),scale:0.8} ~ ~ ~ 0 0 0 0 1 force @a[distance=..160]
particle minecraft:electric_spark ~ ~ ~ 0.2 0.2 0.2 0.05 2 force @a[distance=..160]
