# ejecutor: marcador del centro. Gira 7 grados por tick y coloca al dragon a 9 bloques, mirando en la direccion del movimiento
function dke:compat/yaw_add {d:700}
execute positioned ^ ^ ^9 rotated ~-90 0 as @e[type=minecraft:ender_dragon,tag=dke.fi.mark,limit=1] run tp @s ~ ~ ~ ~ ~
