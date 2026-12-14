# DPB mod 1.0.69: parte de BLAST y FURIOUS BLAST (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FFA62E, blanco -> 2E9BFF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.23: sello de la ronda (VFX SEAL en el suelo, se cierra en 20 ticks o 40 en la ronda 3) y carga en la boca del dragon (VFX ORB). Ejecutor: global (t=1 de cada ronda). Forzar: /dpb attack blast
execute if score $rep dke.lzr matches 1 as @e[type=minecraft:marker,tag=dke.lzr.zone,limit=1] at @s run dpbvfx fx seal ~ ~ ~ 3 0 5 FFA62E 15 20
execute if score $rep dke.lzr matches 2 as @e[type=minecraft:marker,tag=dke.lzr.zone,limit=1] at @s run dpbvfx fx seal ~ ~ ~ 4 45 5 FFA62E 12.73 20
execute if score $rep dke.lzr matches 3 as @e[type=minecraft:marker,tag=dke.lzr.zone,limit=1] at @s run dpbvfx fx seal ~ ~ ~ 6 0 3 77BEFF 12 40
execute if score $rep dke.lzr matches 1 as @e[type=minecraft:ender_dragon,tag=dke.lzr.mark,limit=1] at @s run dpbvfx fx orb ~ ~ ~ ~ ~ ~ 4080FF 0.9 20
execute if score $rep dke.lzr matches 2 as @e[type=minecraft:ender_dragon,tag=dke.lzr.mark,limit=1] at @s run dpbvfx fx orb ~ ~ ~ ~ ~ ~ FFA62E 1.0 20
execute if score $rep dke.lzr matches 3 as @e[type=minecraft:ender_dragon,tag=dke.lzr.mark,limit=1] at @s run dpbvfx fx orb ~ ~ ~ ~ ~ ~ FF5A1A 1.3 40
