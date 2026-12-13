# v116: balas rectas (dke.sb). Ejecutor: global, cada tick desde compat/phase_tick (solo si hay alguna)
execute as @e[type=minecraft:shulker_bullet,tag=dke.sb] at @s run function dke:sb/step
