# v227: el dragon se libera de la Chaos Prison: durante la intro de cp_break_intro (3,53 s = 71 ticks) se PAUSA todo: no corre ningun tick del datapack/TRU.E/tornado (ataques, temporizadores, rayos), los mobs y proyectiles quedan quietos y se cortan los sonidos existentes (todas las categorias salvo musica). Al acabar el sonido se reanuda todo.
scoreboard players set $pz dke.compat 1
scoreboard players set $pzt dke.compat 0
function dke:pz/sounds
execute as @e[type=!player,type=!item,type=!marker,type=!item_display,type=!block_display,type=!text_display,type=!interaction,type=!area_effect_cloud,type=!end_crystal,type=!experience_orb,predicate=dke:dragon_lair] unless data entity @s {NoAI:1b} run tag @s add dke.pz_ai
execute as @e[tag=dke.pz_ai] run data merge entity @s {NoAI:1b}
function dke:pz/proj
