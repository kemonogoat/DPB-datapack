# DPB mod 1.0.69: parte de SCULK VERTICAL (torres)
# DPB mod 1.0.17: sale el laser de cada circulo (f1/sculk_up) / ejecutor: cristal torre / forzar: /function dke:force/cp/t15
execute at @e[type=minecraft:marker,tag=dke.f1rm] positioned over motion_blocking run function dke:f1/sculk_up
kill @e[type=minecraft:marker,tag=dke.f1rm]
tag @a remove dke.f1ts
