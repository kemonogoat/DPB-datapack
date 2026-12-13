# Como el dragon, en su posicion (v308). Genera un bloque de bedrock en el suelo bajo el (heightmap) y empieza la ANIMACION DE MUERTE (sin huevo, particulas hacia arriba, 100 ticks: compat/death_tick). Al acabar, el marcador dke.eggw hace aparecer el huevo (compat/egg_birth)
execute in minecraft:the_end align xz positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ #minecraft:air run setblock ~ ~ ~ minecraft:bedrock
execute at @s align xz run summon minecraft:marker ~0.5 ~0.5 ~0.5 {Tags:["dke.eggw"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.eggw] dke.f1b 0
# DPB mod 1.0.44: muerte VANILLA completa del dragon de Chaos Prison (200 ticks: disolucion, rayos y explosiones; vfx.client.CpDeath) antes del huevo; sigue visible y sube (compat/cpd_hold) / ejecutor: el dragon / forzar: /dpb skip chaos
tag @s add dke.cpdie
data modify entity @s Invisible set value 0b
dpbhook cpdeath start
playsound minecraft:entity.ender_dragon.death hostile @a[distance=..128] ~ ~ ~ 4 1
