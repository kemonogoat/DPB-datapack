# DPB mod 1.0.69: parte de FURIOUS BLAST (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FFA62E, blanco -> 2E9BFF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v129: quemadura del suelo: 5 de dano cada 1 s al pisar la obsidiana. Ejecutor: jugador (compat/phase_tick). Forzar: /function dke:force/furious_blast
scoreboard players add @s dke.fblc 0
execute if score @s dke.fblc matches 1.. run scoreboard players remove @s dke.fblc 1
execute unless entity @e[type=minecraft:marker,tag=dke.fbl.b,distance=..1.0,limit=1] run return 0
execute if score @s dke.fblc matches 1.. run return 0
damage @s 5 minecraft:on_fire
# DPB mod 1.0.23: quemadura con VFX (fuego morado que sube + chispas). Forzar: /dpb attack furious_blast
dpbvfx fx flame ~ ~ ~ ~ ~ ~ F29E2C 0.7 14
dpbvfx sparks ~ ~0.4 ~ FFA62E 8 0.3 10
scoreboard players set @s dke.fblc 20
