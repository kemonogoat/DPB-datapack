# DPB mod 1.0: se salto el monologo: en vez de empezar la pelea empieza ya la secuencia de invocacion (qt 1549: pista intro, espiral de pilares, rayos y temblor); el mob vuelve a vida llena para que un segundo golpe si salte a la pelea / ejecutor: global (compat/seq_run) / forzar: function dke:compat/seq_skip durante el monologo
title @a[predicate=dke:dragon_lair] clear
stopsound @a * dke:music.inter
execute as @e[tag=dke.seqmob] at @s run particle minecraft:reverse_portal ~ ~1 ~ 0.4 0.6 0.4 0.4 40 force
execute as @e[tag=dke.seqmob] run data modify entity @s Health set value 1024.0f
scoreboard players set $qt dke.compat 1548
