# DPB mod 1.0.69: parte de BLAST y FURIOUS BLAST (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FFA62E, blanco -> 2E9BFF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.23: impacto del laser con VFX (destello, onda por el suelo, explosion, chispas y humo) en vez de particulas; ronda 3: explosion de fuego y segunda onda naranja. Ejecutor: marcador dke.lzr.zone. Forzar: /dpb attack blast
dpbvfx flash ~ ~1 ~ 77BEFF 7 6
execute if score $rep dke.lzr matches 1 run dpbvfx fx wave ~ ~0.3 ~ ~ ~1 ~ FFA62E 1 16
execute if score $rep dke.lzr matches 2 run dpbvfx fx wave ~ ~0.3 ~ ~ ~1 ~ FFA62E 1 16
execute if score $rep dke.lzr matches 3 run dpbvfx fx wave ~ ~0.3 ~ ~ ~1 ~ 77BEFF 1 20
execute if score $rep dke.lzr matches 1 run dpbvfx burst ~ ~1 ~ FFA62E 2.2
execute if score $rep dke.lzr matches 2 run dpbvfx burst ~ ~1 ~ FFA62E 2.4
execute if score $rep dke.lzr matches 3 run dpbvfx blastwave ~ ~0.5 ~ 3
execute if score $rep dke.lzr matches 3 run function dke:lzr/impact_fire
dpbvfx sparks ~ ~1 ~ 77BEFF 22 0.8 26
dpbvfx smoke ~ ~0.5 ~ 301F09 2.2 6 50
# sonido: retumbe grave con eco (3 variantes) encima de la explosion
execute if score $rep dke.lzr matches 1 run playsound dke:fx.blast.impact hostile @a[distance=..160] ~ ~ ~ 4 1.1
execute if score $rep dke.lzr matches 2 run playsound dke:fx.blast.impact hostile @a[distance=..160] ~ ~ ~ 4.5 1.0
execute if score $rep dke.lzr matches 3 run playsound dke:fx.blast.impact hostile @a[distance=..160] ~ ~ ~ 6 0.85
playsound minecraft:block.amethyst_cluster.break hostile @a[distance=..160] ~ ~ ~ 3 0.6
