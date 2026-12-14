# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
# Ejecutor: tridente clavado, posicionado en su cola. Marcador de extremo con el mismo id
summon minecraft:marker ~ ~ ~ {Tags:["dke.omt","dke.omt.cpt","dke.omt.new"]}
scoreboard players operation @n[type=minecraft:marker,tag=dke.omt.new] dke.omc = @s dke.omc
tag @e[type=minecraft:marker,tag=dke.omt.new] remove dke.omt.new
