# la orbe original + 2 copias = x3. Ejecutor: orbe
data modify storage dke:raid x set value {v:1,c:1}
data modify storage dke:raid x.v set from entity @s Value
data modify storage dke:raid x.c set from entity @s Count
tag @s add dke.x3
function dke:raid/x3s with storage dke:raid x
