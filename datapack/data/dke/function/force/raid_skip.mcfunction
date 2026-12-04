# v359: SALTA las 7 oleadas de la raid (solo si esta en curso): borra los enemigos sin botin y da la raid por superada (victoria normal: cristales vulnerables, musica, etc.). Uso: /function dke:force/raid_skip
execute unless score $rd dke.raid matches 1 run return run tellraw @s {"text":"La raid no esta en curso (solo funciona durante las oleadas de Set of Fools).","color":"red"}
scoreboard players set $rw dke.raid 7
execute as @e[tag=dke.raider] run data merge entity @s {DeathLootTable:"minecraft:empty"}
kill @e[tag=dke.raider]
# Ultimate v172: tambien el warden/wither de la oleada (sin reliquia) / ejecutor: jugador / forzar: /function dke:force/wave_skip
function dke:raid/bs_kill
function dke:raid/victory
# Ultimate v155: al saltar la raid suena la musica de la oleada 7 (Ultimate v160: tema finals) hasta romper los cristales / ejecutor: jugador / forzar: function dke:force/raid_skip
function dke:music/rm_set
