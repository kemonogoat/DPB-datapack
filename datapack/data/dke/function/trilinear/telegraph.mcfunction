# dke:trilinear/telegraph (as marcador) aristas de aviso a ras de suelo, solo donde hay jugadores a <64 bloques
execute positioned ~-30 ~ ~-40 if entity @a[distance=..64,limit=1] run function dke:trilinear/edge/x
execute positioned ~-10 ~ ~-40 if entity @a[distance=..64,limit=1] run function dke:trilinear/edge/x
execute positioned ~10 ~ ~-40 if entity @a[distance=..64,limit=1] run function dke:trilinear/edge/x
execute positioned ~30 ~ ~-40 if entity @a[distance=..64,limit=1] run function dke:trilinear/edge/x
execute positioned ~-40 ~ ~-30 if entity @a[distance=..64,limit=1] run function dke:trilinear/edge/z
execute positioned ~-40 ~ ~-10 if entity @a[distance=..64,limit=1] run function dke:trilinear/edge/z
execute positioned ~-40 ~ ~10 if entity @a[distance=..64,limit=1] run function dke:trilinear/edge/z
execute positioned ~-40 ~ ~30 if entity @a[distance=..64,limit=1] run function dke:trilinear/edge/z
execute positioned ~-30 ~ ~40 if entity @a[distance=..64,limit=1] run function dke:trilinear/edge/x
execute positioned ~-10 ~ ~40 if entity @a[distance=..64,limit=1] run function dke:trilinear/edge/x
execute positioned ~10 ~ ~40 if entity @a[distance=..64,limit=1] run function dke:trilinear/edge/x
execute positioned ~30 ~ ~40 if entity @a[distance=..64,limit=1] run function dke:trilinear/edge/x
execute positioned ~40 ~ ~-30 if entity @a[distance=..64,limit=1] run function dke:trilinear/edge/z
execute positioned ~40 ~ ~-10 if entity @a[distance=..64,limit=1] run function dke:trilinear/edge/z
execute positioned ~40 ~ ~10 if entity @a[distance=..64,limit=1] run function dke:trilinear/edge/z
execute positioned ~40 ~ ~30 if entity @a[distance=..64,limit=1] run function dke:trilinear/edge/z
