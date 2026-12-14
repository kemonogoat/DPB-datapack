# DPB mod 1.0.69: parte de GRAVITY-SHOCK (Prime)
# Ejecutor: torre (cristal), en su posicion.
execute positioned ~ ~1.5 ~ facing entity @a[tag=dke.gs.t,limit=1] feet positioned ^ ^ ^4 run function dke:crystals/launcher/fire
# Ultimate v113: marca el ojo recien lanzado (estela y explosion de color). Ejecutor: torre. Forzar: /function dke:force/gravity_shock
tag @e[type=minecraft:item_display,tag=dke.projectile.eye,tag=!dke.gs.eye,distance=..8] add dke.gs.eye
