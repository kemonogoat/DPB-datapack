# DPB mod 1.0.69: parte de SUPER DIVE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 2E9BFF, blanco -> FFA62E; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# cada tick mientras el dragon con dke.sdv sube/carga (bosstime 1001..1040). Ejecutor: dragon.
particle minecraft:electric_spark ~ ~ ~ 4 2 4 0.2 6 force @a[distance=..128]
particle minecraft:end_rod ~ ~ ~ 3 1.5 3 0.05 2 force @a[distance=..128]
execute if score @s trueEnding_bosstime matches 1021 run playsound minecraft:entity.warden.sonic_charge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 1
# Ultimate v108: anillo de dust que se cierra alrededor del dragon (20 fotogramas) y chispas que crecen. Ejecutor: dragon. Forzar: /function dke:force/super_dive
# DPB mod 1.0.3: anillo de carga del super dive = anillo pixelado del mod (antes polvo vanilla dvx/ring_*)
execute if score @s trueEnding_bosstime matches 1001..1039 if score 5tick trueEnding_clock matches 1 run dpbvfx groundring @s 2e9bff 10 8
execute if score @s trueEnding_bosstime matches 1021.. run particle minecraft:electric_spark ~ ~ ~ 3 1.5 3 0.4 8 force @a[distance=..128]
execute if score @s trueEnding_bosstime matches 1033.. run particle minecraft:end_rod ~ ~ ~ 1.5 1 1.5 0.15 6 force @a[distance=..128]
