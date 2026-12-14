# DPB mod 1.0.69: parte de TOWER SONIC (torres)
# DPB mod 1.0: la marca sigue al jugador por el suelo (si salta o vuela no sube con el) / ejecutor: cristal torre / forzar: /function dke:force/cp/t1
execute as @e[type=minecraft:marker,tag=dke.f1mark] at @a[tag=dke.f1ts,limit=1] positioned over motion_blocking run tp @s ~ ~ ~
function dke:f1/tline