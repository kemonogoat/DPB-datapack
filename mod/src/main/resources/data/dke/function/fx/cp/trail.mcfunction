# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v99: estelas de los proyectiles de Chaos Prison/torres (tag dke.fxt), cada 2 ticks. Ejecutor: global. Forzar: se activa solo al haber proyectiles
scoreboard players add $fxk dke.f1 1
execute if score $fxk dke.f1 matches ..1 run return 0
scoreboard players set $fxk dke.f1 0
execute as @e[type=minecraft:wither_skull,tag=dke.fxt] at @s run dpbvfx shape soul 1 0 3FD0FF 0,0,0,0.1,0.1,0.1,0.01,1
execute as @e[type=minecraft:wither_skull,tag=dke.fxt] at @s run dpbvfx shape smoke 0.6 0 3A3A3A 0,0,0,0.1,0.1,0.1,0.01,1
execute as @e[type=minecraft:small_fireball,tag=dke.fxt] at @s run dpbvfx shape flame 1 0 FF8A2A 0,0,0,0.1,0.1,0.1,0.01,2
execute as @e[type=minecraft:wind_charge,tag=dke.fxt] at @s run dpbvfx shape smoke 0.8 0 D0D0D0 0,0,0,0.15,0.15,0.15,0.01,2
execute as @e[type=minecraft:shulker_bullet,tag=dke.fxt] at @s run dpbvfx shape glow 0.8 0 B050C0 0,0,0,0.1,0.1,0.1,0,1
