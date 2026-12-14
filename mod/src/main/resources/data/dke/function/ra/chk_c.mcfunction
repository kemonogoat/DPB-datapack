# DPB mod 1.0.69: parte de RAIN AMETHYST (Prime)
# Ultimate v93 RAIN AMETHYST (Prime, id 29): distancia horizontal del jugador dke.ra.pl a este centro (marker dke.ra.h a la altura del centro con la X y Z del jugador). Ejecutor: marker del centro. Forzar: /function dke:force/rain_amethyst
tp @e[type=minecraft:marker,tag=dke.ra.h,limit=1] ~ ~ ~
data modify entity @e[type=minecraft:marker,tag=dke.ra.h,limit=1] Pos[0] set from entity @a[tag=dke.ra.pl,limit=1] Pos[0]
data modify entity @e[type=minecraft:marker,tag=dke.ra.h,limit=1] Pos[2] set from entity @a[tag=dke.ra.pl,limit=1] Pos[2]
$execute if entity @e[type=minecraft:marker,tag=dke.ra.h,distance=$(a)..$(b)] run tag @a[tag=dke.ra.pl] add dke.ra.in
