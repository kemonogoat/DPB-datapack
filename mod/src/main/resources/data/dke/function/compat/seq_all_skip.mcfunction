# DPB mod 1.0.44: salto de TODA la intro de Prime (dos clics, CineSkip estados 3 y 4: muerte vanilla, caida del huevo, monologo e invocacion): corta la muerte y el huevo, y $qt pasa a 1975 para que el siguiente tick haga la onda y el final (compat/sp_drop + sp_wave + seq_end: dragon libre en Prime) / ejecutor: global (vfx.CineSkip) / forzar: function dke:compat/seq_all_skip
title @a[predicate=dke:dragon_lair] clear
tag @e[type=minecraft:ender_dragon,tag=dke.cpdie] remove dke.cpdie
dpbhook cpdeath stop
kill @e[type=minecraft:marker,tag=dke.eggw]
kill @e[type=minecraft:marker,tag=dke.eggm]
kill @e[type=minecraft:block_display,tag=dke.egg]
dpbvfx orb seqfall off ~ ~ ~ b04cff 1 1 1
stopsound @a * dke:soul.glow_soul
effect clear @a minecraft:darkness
scoreboard players set $seqst dke.compat 1
scoreboard players set $qt dke.compat 1975
dpbvfx cinestop @a
