# DPB mod 1.0.28: se salta la secuencia de invocacion tras el monologo (dos clics, CineSkip): $qt pasa a 1975 para que el siguiente tick haga la onda y el final (compat/sp_wave + compat/seq_end: para la musica, dragon libre en Prime) y devuelve la camara. Ejecutor: servidor. Forzar: tras el monologo, mantener los dos clics
title @a[predicate=dke:dragon_lair] clear
scoreboard players set $qt dke.compat 1975
dpbvfx cinestop @a
