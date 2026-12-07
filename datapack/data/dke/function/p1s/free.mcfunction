# Llamado desde compat/phase_free: el dragon se libera de la Chaos Prison (misma fase). Suena la intro de la liberacion y despues su bucle
# Ultimate v195: si estan las llaves de la prision, el cubo se rompe con su corte (p1s/pk_free -> pk_seq tick 45); si no, como antes (cube_off) / ejecutor: dragon / forzar: function dke:force/free_dragon
execute if entity @e[type=minecraft:marker,tag=dke.pkm,limit=1] run function dke:p1s/pk_free
execute unless entity @e[type=minecraft:marker,tag=dke.pkm,limit=1] run function dke:p1s/cube_off
# DPB mod 1.0: al liberarse (50 %) la obsidiana y la obsidiana llorosa infectan el suelo desde el centro hacia fuera, con degradado hasta el end stone (se quita en el reinicio de la isla / jardin) / ejecutor: dragon / forzar: /function dke:force/free_dragon
dpbhook island infect
execute unless score $p1on dke.compat matches 1 run return 0
execute unless score $pmn dke.compat matches 2 run return 0
stopsound @a * dke:music.chaos_prison
scoreboard players reset @a dke.pmh
scoreboard players set $pmt dke.compat 0
scoreboard players set $pmn dke.compat 3
function dke:pz/start
