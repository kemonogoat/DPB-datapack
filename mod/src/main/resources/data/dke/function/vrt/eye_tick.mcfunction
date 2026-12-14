# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# v89: ojo del laser (ejecutor: el ojo). Igual que el de las torres (2 bloques/tick, particulas glow/portal, mismo impacto) pero SIN buscar al jugador: sigue la recta del laser. Vive 40 ticks (80 bloques, como las lineas del laser).
scoreboard players add @s dke.vrt 1
tp @s ^ ^ ^2
execute if entity @a[distance=..3,gamemode=!spectator,gamemode=!creative,limit=1] run return run function dke:tick_entities/projectile_behavior/eye_projectile/eye_projectile_hit
execute if block ~ ~ ~ #dke:end_ground run return run function dke:tick_entities/projectile_behavior/eye_projectile/eye_projectile_hit
execute if score @s dke.vrt matches 40.. run kill @s
