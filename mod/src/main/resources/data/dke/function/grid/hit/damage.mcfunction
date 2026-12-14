# DPB mod 1.0.69: parte de ENDER GRID (Prime)
# dke:grid/hit/damage   (as player) 10 corazones, tipo magic = ignora la armadura. Una vez por oleada (tag eg_hit)
damage @s 20 minecraft:magic
tag @s add eg_hit
particle minecraft:end_rod ~ ~1 ~ 0.3 0.7 0.3 0.2 30
particle minecraft:electric_spark ~ ~1 ~ 0.4 0.8 0.4 0.3 20
playsound minecraft:entity.lightning_bolt.impact master @a ~ ~ ~ 1 2.0
