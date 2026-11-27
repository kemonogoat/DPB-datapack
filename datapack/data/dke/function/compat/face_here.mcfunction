# Sustituto de 'rotate @s ~ ~' (rotacion de la ejecucion, p.ej. tras 'facing') para pasajeros.
summon marker ~ ~ ~ {Tags:["dke.compat.rot"]}
execute as @e[type=marker,tag=dke.compat.rot,distance=..0.01,limit=1] run tp @s ~ ~ ~ ~ ~
data modify entity @s Rotation set from entity @e[type=marker,tag=dke.compat.rot,distance=..0.01,limit=1] Rotation
kill @e[type=marker,tag=dke.compat.rot,distance=..0.01]
