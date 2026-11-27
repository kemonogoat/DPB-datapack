# Ultimate v89: barras de vida en automatico ($barm 0): ocultas hasta que empieza la pelea (disparo al shulker) y mientras no hay pelea. Ejecutor: jugador. Forzar: este comando
scoreboard players set $barm dke.compat 0
tellraw @a {"text":"[DKE] Barras de vida: AUTOMATICO (se activan al empezar la pelea)","color":"light_purple"}
