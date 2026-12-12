# DPB mod 1.0.23: sello de la ronda (VFX SEAL en el suelo, se cierra en 20 ticks o 40 en la ronda 3) y carga en la boca del dragon (VFX ORB). Ejecutor: global (t=1 de cada ronda). Forzar: /dpb attack blast
execute if score $rep dke.lzr matches 1 as @e[type=minecraft:marker,tag=dke.lzr.zone,limit=1] at @s run dpbvfx fx seal ~ ~ ~ 3 0 5 FF33BF 15 20
execute if score $rep dke.lzr matches 2 as @e[type=minecraft:marker,tag=dke.lzr.zone,limit=1] at @s run dpbvfx fx seal ~ ~ ~ 4 45 5 B34DFF 12.73 20
execute if score $rep dke.lzr matches 3 as @e[type=minecraft:marker,tag=dke.lzr.zone,limit=1] at @s run dpbvfx fx seal ~ ~ ~ 6 0 3 FFFFFF 12 40
execute if score $rep dke.lzr matches 1 as @e[type=minecraft:ender_dragon,tag=dke.lzr.mark,limit=1] at @s run dpbvfx fx orb ~ ~ ~ ~ ~ ~ 4080FF 0.9 20
execute if score $rep dke.lzr matches 2 as @e[type=minecraft:ender_dragon,tag=dke.lzr.mark,limit=1] at @s run dpbvfx fx orb ~ ~ ~ ~ ~ ~ B34DFF 1.0 20
execute if score $rep dke.lzr matches 3 as @e[type=minecraft:ender_dragon,tag=dke.lzr.mark,limit=1] at @s run dpbvfx fx orb ~ ~ ~ ~ ~ ~ FF5A1A 1.3 40
