# Ultimate v140: tecla suelta acertada: la espada deja de brillar y, a los 2 ticks, vuelve el pulsar E (parte B). Ejecutor: jugador (lo llama el mod). Forzar: /function dke:qte/sword_k_ok
scoreboard players set @s dke.qss 2
scoreboard players set @s dke.qst 2
scoreboard players set @s dke.qscd 80
playsound minecraft:block.note_block.chime player @s ~ ~ ~ 1 1.5
execute as @e[type=minecraft:item_display,tag=dke.qs.l,limit=1] run data merge entity @s {Glowing:0b}
execute as @e[type=minecraft:item_display,tag=dke.qs.l,limit=1] run data remove entity @s brightness
