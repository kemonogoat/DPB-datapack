scoreboard players add @s dke.cooldown 0
scoreboard players add @s dke.cooldown 1
# DPB mod 1.0.35: sin particulas vanilla (las chispas y la estela las pone TowerFx) / ejecutor: ojo / forzar: /dpb attack cp/t3
tp ^ ^ ^2
execute if score @s dke.cooldown matches 5.. run function dke:tick_entities/projectile_behavior/eye_projectile/eye_projectile_realign
execute if entity @a[distance=..3,nbt={FallFlying:0b},limit=1] run function dke:tick_entities/projectile_behavior/eye_projectile/eye_projectile_hit
execute if entity @a[distance=..5,predicate=dke:flying,limit=1] run function dke:tick_entities/projectile_behavior/eye_projectile/eye_projectile_hit
execute if block ~ ~ ~ #dke:end_ground run function dke:tick_entities/projectile_behavior/eye_projectile/eye_projectile_hit
execute unless predicate dke:dragon_lair run function dke:tick_entities/projectile_behavior/eye_projectile/eye_projectile_hit