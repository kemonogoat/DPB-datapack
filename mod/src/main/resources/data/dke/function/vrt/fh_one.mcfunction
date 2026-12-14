# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# ejecutor: marcador de la figura original, en su posicion y rotacion. Crea los 4 rayos extra paralelos a +-9 y +-18 bloques (marcadores de figura con tag dke.vrt.fx: reciben las mismas lineas, contacto -> explosion de creeper cargado, flashes, ojos, particulas y la 2.a onda que el original)
summon minecraft:marker ^9 ^ ^ {Tags:["dke.vrt.fig","dke.vrt.fx","dke.vrt.new"]}
data modify entity @n[type=minecraft:marker,tag=dke.vrt.new] Rotation set from entity @s Rotation
tag @n[type=minecraft:marker,tag=dke.vrt.new] remove dke.vrt.new
summon minecraft:marker ^-9 ^ ^ {Tags:["dke.vrt.fig","dke.vrt.fx","dke.vrt.new"]}
data modify entity @n[type=minecraft:marker,tag=dke.vrt.new] Rotation set from entity @s Rotation
tag @n[type=minecraft:marker,tag=dke.vrt.new] remove dke.vrt.new
summon minecraft:marker ^18 ^ ^ {Tags:["dke.vrt.fig","dke.vrt.fx","dke.vrt.new"]}
data modify entity @n[type=minecraft:marker,tag=dke.vrt.new] Rotation set from entity @s Rotation
tag @n[type=minecraft:marker,tag=dke.vrt.new] remove dke.vrt.new
summon minecraft:marker ^-18 ^ ^ {Tags:["dke.vrt.fig","dke.vrt.fx","dke.vrt.new"]}
data modify entity @n[type=minecraft:marker,tag=dke.vrt.new] Rotation set from entity @s Rotation
tag @n[type=minecraft:marker,tag=dke.vrt.new] remove dke.vrt.new
