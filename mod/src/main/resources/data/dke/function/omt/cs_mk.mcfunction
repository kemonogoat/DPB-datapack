# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
# crea un cable de la cola $ca a la cola $cb ($cc 1 = blanco, 2 = azul). El marcador del cable lleva en dke.omc el id del destino
tag @e[type=minecraft:marker,tag=dke.omt.cpt] remove dke.omt.dst
execute as @e[type=minecraft:marker,tag=dke.omt.cpt] if score @s dke.omc = $cb dke.omt run tag @s add dke.omt.dst
execute as @e[type=minecraft:marker,tag=dke.omt.cpt] if score @s dke.omc = $ca dke.omt at @s run summon minecraft:marker ~ ~ ~ {Tags:["dke.omt","dke.omt.cb","dke.omt.new"]}
execute as @n[type=minecraft:marker,tag=dke.omt.new] at @s run tp @s ~ ~ ~ facing entity @n[type=minecraft:marker,tag=dke.omt.dst] feet
scoreboard players operation @n[type=minecraft:marker,tag=dke.omt.new] dke.omc = $cb dke.omt
execute if score $cc dke.omt matches 1 run tag @n[type=minecraft:marker,tag=dke.omt.new] add dke.omt.cw
execute if score $cc dke.omt matches 2 run tag @n[type=minecraft:marker,tag=dke.omt.new] add dke.omt.cbl
tag @e[type=minecraft:marker,tag=dke.omt.new] remove dke.omt.new
tag @e[type=minecraft:marker,tag=dke.omt.cpt] remove dke.omt.dst
