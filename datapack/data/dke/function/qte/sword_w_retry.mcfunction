# Ultimate v142: si se acaba el tiempo de una parte de pulsar W, no falla: esa misma parte vuelve a empezar a los 2 ticks (sin limite de intentos). $(p) = qss de reintento: 3 parte A, 4 parte B. Ejecutor: jugador (lo llama el mod). Forzar: /function dke:qte/sword_w_retry {p:3}
$scoreboard players set @s dke.qss $(p)
scoreboard players set @s dke.qst 2
scoreboard players set @s dke.qscd 80
playsound minecraft:block.note_block.bass player @s ~ ~ ~ 0.6 0.8
