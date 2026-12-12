# DPB mod 1.0.41: solo queda el ojo del lanzador de las torres (crystals/launcher/fire) / ejecutor: proyectil dke.projectile / forzar: torre lanzadora
scoreboard players add @s dke.time 0
scoreboard players add @s dke.time 1
execute if entity @s[tag=dke.projectile.eye] run function dke:tick_entities/projectile_behavior/eye_projectile
execute if score @s dke.time matches 300.. run kill @s