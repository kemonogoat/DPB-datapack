# DPB mod 1.0.69: parte de METEOR BURST (Prime)
# Ultimate v90: pone magic fire en el primer hueco de aire con suelo solido, buscando de 2 bloques arriba a 5 abajo del impacto. Ejecutor: carga lanzada (mb/fire). Forzar: /function dke:force/meteor_burst
execute if block ~ ~2 ~ #minecraft:air unless block ~ ~1 ~ #dke:sk_pass run return run setblock ~ ~2 ~ illagerinvasion:magic_fire
execute if block ~ ~1 ~ #minecraft:air unless block ~ ~0 ~ #dke:sk_pass run return run setblock ~ ~1 ~ illagerinvasion:magic_fire
execute if block ~ ~0 ~ #minecraft:air unless block ~ ~-1 ~ #dke:sk_pass run return run setblock ~ ~0 ~ illagerinvasion:magic_fire
execute if block ~ ~-1 ~ #minecraft:air unless block ~ ~-2 ~ #dke:sk_pass run return run setblock ~ ~-1 ~ illagerinvasion:magic_fire
execute if block ~ ~-2 ~ #minecraft:air unless block ~ ~-3 ~ #dke:sk_pass run return run setblock ~ ~-2 ~ illagerinvasion:magic_fire
execute if block ~ ~-3 ~ #minecraft:air unless block ~ ~-4 ~ #dke:sk_pass run return run setblock ~ ~-3 ~ illagerinvasion:magic_fire
execute if block ~ ~-4 ~ #minecraft:air unless block ~ ~-5 ~ #dke:sk_pass run return run setblock ~ ~-4 ~ illagerinvasion:magic_fire
execute if block ~ ~-5 ~ #minecraft:air unless block ~ ~-6 ~ #dke:sk_pass run return run setblock ~ ~-5 ~ illagerinvasion:magic_fire
