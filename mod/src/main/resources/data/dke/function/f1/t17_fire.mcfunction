# DPB mod 1.0.69: parte de SCULK VERTICAL x5 (torres)
# DPB mod 1.0.17: laser de sculk hacia arriba desde la marca (f1/sculk_up) / ejecutor: cristal torre / forzar: /function dke:force/cp/t17
execute at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] positioned over motion_blocking run function dke:f1/sculk_up
kill @e[type=minecraft:marker,tag=dke.f1mark]
tag @a remove dke.f1ts
