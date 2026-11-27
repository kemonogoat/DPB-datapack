# Ultimate v99: estelas de los proyectiles de Chaos Prison/torres (tag dke.fxt), cada 2 ticks. Ejecutor: global. Forzar: se activa solo al haber proyectiles
scoreboard players add $fxk dke.f1 1
execute if score $fxk dke.f1 matches ..1 run return 0
scoreboard players set $fxk dke.f1 0
execute as @e[type=minecraft:wither_skull,tag=dke.fxt] at @s run particle minecraft:soul_fire_flame ~ ~ ~ 0.1 0.1 0.1 0.01 1 force @a[distance=..80]
execute as @e[type=minecraft:wither_skull,tag=dke.fxt] at @s run particle minecraft:smoke ~ ~ ~ 0.1 0.1 0.1 0.01 1 force @a[distance=..80]
execute as @e[type=minecraft:small_fireball,tag=dke.fxt] at @s run particle minecraft:flame ~ ~ ~ 0.1 0.1 0.1 0.01 2 force @a[distance=..80]
execute as @e[type=minecraft:wind_charge,tag=dke.fxt] at @s run particle minecraft:white_smoke ~ ~ ~ 0.15 0.15 0.15 0.01 2 force @a[distance=..80]
execute as @e[type=minecraft:tnt,tag=dke.fxt] at @s run particle minecraft:flame ~ ~0.6 ~ 0.1 0.1 0.1 0.01 1 force @a[distance=..80]
execute as @e[type=minecraft:tnt,tag=dke.fxt] at @s run particle minecraft:large_smoke ~ ~0.6 ~ 0.1 0.1 0.1 0.01 1 force @a[distance=..80]
execute as @e[type=minecraft:shulker_bullet,tag=dke.fxt] at @s run particle minecraft:witch ~ ~ ~ 0.1 0.1 0.1 0 1 force @a[distance=..80]
