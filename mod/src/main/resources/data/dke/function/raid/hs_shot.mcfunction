# Ultimate v175: macro e (entidad), x (nbt extra): bola de fuego en la direccion de la mirada del contexto, con el mob como dueno / ejecutor: ghast o blaze (posicion y giro del disparo) / forzar: hs_g o hs_b
$summon $(e) ~ ~ ~ {Tags:["dke.hsn"]$(x)}
function dke:f1/vec
execute as @e[tag=dke.hsn,limit=1] run data modify entity @s Motion set from entity @e[type=minecraft:marker,tag=dke.f1m,limit=1] Pos
execute as @e[tag=dke.hsn,limit=1] run data modify entity @s power set from entity @e[type=minecraft:marker,tag=dke.f1p,limit=1] Pos
data modify entity @e[tag=dke.hsn,limit=1] Owner set from entity @s UUID
tag @e[tag=dke.hsn] remove dke.hsn
function dke:f1/vec_kill
