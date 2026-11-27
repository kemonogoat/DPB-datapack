# Ultimate v102: onda y chispas de la explosion llegan mas lejos (anillo end_rod mas rapido, sonic booms a radio 4, humo mas abierto). Ejecutor: marcador dke.lzr.zone. Forzar: /function dke:force/blast
# Ultimate v100: impacto del laser: destello, onda expansiva en anillo, sonic booms alrededor, chispas, humo y retumbe con eco (dke:fx.blast.impact, 3 variantes). Ejecutor: marcador dke.lzr.zone. Forzar: /function dke:force/blast
particle minecraft:flash ~ ~1 ~ 0 0 0 0 1 force @a[distance=..128]
execute unless score $rep dke.lzr matches 3 run particle minecraft:explosion ~ ~1 ~ 1 0.5 1 0 4 force @a[distance=..128]
execute if score $rep dke.lzr matches 3 run particle minecraft:explosion_emitter ~ ~1 ~ 0 0 0 0 1 force @a[distance=..128]
# onda expansiva en el suelo
particle minecraft:end_rod ~ ~0.3 ~ 1.000 0 0.000 1.15 0 force @a[distance=..128]
particle minecraft:end_rod ~ ~0.3 ~ 0.966 0 0.259 1.15 0 force @a[distance=..128]
particle minecraft:end_rod ~ ~0.3 ~ 0.866 0 0.500 1.15 0 force @a[distance=..128]
particle minecraft:end_rod ~ ~0.3 ~ 0.707 0 0.707 1.15 0 force @a[distance=..128]
particle minecraft:end_rod ~ ~0.3 ~ 0.500 0 0.866 1.15 0 force @a[distance=..128]
particle minecraft:end_rod ~ ~0.3 ~ 0.259 0 0.966 1.15 0 force @a[distance=..128]
particle minecraft:end_rod ~ ~0.3 ~ 0.000 0 1.000 1.15 0 force @a[distance=..128]
particle minecraft:end_rod ~ ~0.3 ~ -0.259 0 0.966 1.15 0 force @a[distance=..128]
particle minecraft:end_rod ~ ~0.3 ~ -0.500 0 0.866 1.15 0 force @a[distance=..128]
particle minecraft:end_rod ~ ~0.3 ~ -0.707 0 0.707 1.15 0 force @a[distance=..128]
particle minecraft:end_rod ~ ~0.3 ~ -0.866 0 0.500 1.15 0 force @a[distance=..128]
particle minecraft:end_rod ~ ~0.3 ~ -0.966 0 0.259 1.15 0 force @a[distance=..128]
particle minecraft:end_rod ~ ~0.3 ~ -1.000 0 0.000 1.15 0 force @a[distance=..128]
particle minecraft:end_rod ~ ~0.3 ~ -0.966 0 -0.259 1.15 0 force @a[distance=..128]
particle minecraft:end_rod ~ ~0.3 ~ -0.866 0 -0.500 1.15 0 force @a[distance=..128]
particle minecraft:end_rod ~ ~0.3 ~ -0.707 0 -0.707 1.15 0 force @a[distance=..128]
particle minecraft:end_rod ~ ~0.3 ~ -0.500 0 -0.866 1.15 0 force @a[distance=..128]
particle minecraft:end_rod ~ ~0.3 ~ -0.259 0 -0.966 1.15 0 force @a[distance=..128]
particle minecraft:end_rod ~ ~0.3 ~ -0.000 0 -1.000 1.15 0 force @a[distance=..128]
particle minecraft:end_rod ~ ~0.3 ~ 0.259 0 -0.966 1.15 0 force @a[distance=..128]
particle minecraft:end_rod ~ ~0.3 ~ 0.500 0 -0.866 1.15 0 force @a[distance=..128]
particle minecraft:end_rod ~ ~0.3 ~ 0.707 0 -0.707 1.15 0 force @a[distance=..128]
particle minecraft:end_rod ~ ~0.3 ~ 0.866 0 -0.500 1.15 0 force @a[distance=..128]
particle minecraft:end_rod ~ ~0.3 ~ 0.966 0 -0.259 1.15 0 force @a[distance=..128]
execute if score $rep dke.lzr matches 3 run function dke:lzr/impact_fire
particle minecraft:sonic_boom ~4.00 ~0.8 ~0.00 0 0 0 0 1 force @a[distance=..128]
particle minecraft:sonic_boom ~2.00 ~0.8 ~3.47 0 0 0 0 1 force @a[distance=..128]
particle minecraft:sonic_boom ~-2.00 ~0.8 ~3.47 0 0 0 0 1 force @a[distance=..128]
particle minecraft:sonic_boom ~-4.00 ~0.8 ~0.00 0 0 0 0 1 force @a[distance=..128]
particle minecraft:sonic_boom ~-2.00 ~0.8 ~-3.47 0 0 0 0 1 force @a[distance=..128]
particle minecraft:sonic_boom ~2.00 ~0.8 ~-3.47 0 0 0 0 1 force @a[distance=..128]
# chispas que caen y humo que queda
particle minecraft:firework ~ ~1 ~ 0.8 0.5 0.8 0.45 16 force @a[distance=..128]
particle minecraft:lava ~ ~0.5 ~ 0.8 0.2 0.8 0 4 force @a[distance=..128]
particle minecraft:campfire_cosy_smoke ~ ~0.5 ~ 2 0.2 2 0.01 5 force @a[distance=..128]
# sonido: retumbe grave con eco (3 variantes) encima de la explosion
execute if score $rep dke.lzr matches 1 run playsound dke:fx.blast.impact hostile @a[distance=..160] ~ ~ ~ 4 1.1
execute if score $rep dke.lzr matches 2 run playsound dke:fx.blast.impact hostile @a[distance=..160] ~ ~ ~ 4.5 1.0
execute if score $rep dke.lzr matches 3 run playsound dke:fx.blast.impact hostile @a[distance=..160] ~ ~ ~ 6 0.85
playsound minecraft:block.amethyst_cluster.break hostile @a[distance=..160] ~ ~ ~ 3 0.6
