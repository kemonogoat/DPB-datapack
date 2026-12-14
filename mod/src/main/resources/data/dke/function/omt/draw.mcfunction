# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
# Dibujo antiguo con particulas: solo si $pdraw dke.omt = 1 (respaldo si el item_display no se ve bien)
execute unless score $pdraw dke.omt matches 1 run return 0
execute if entity @s[tag=dke.omt.b] run function dke:omt/tri_b
execute if entity @s[tag=dke.omt.g] run function dke:omt/tri_g
