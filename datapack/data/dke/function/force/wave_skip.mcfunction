# Ultimate v157: SALTA la oleada actual de Set of Fools. Oleada en curso: quita sus mobs (sin botin) y la cola -> descanso con shulker (o victoria en la 7). En un descanso: empieza ya la siguiente. En la oleada 7 (o con la raid superada) ademas rompe los 4 cristales -> outro, ojo de ender (v160), gateway e intro de la Chaos Prison / ejecutor: jugador / forzar: /function dke:force/wave_skip
execute unless score $p1s dke.compat matches 1 run return run tellraw @s {"text":"Solo funciona durante Set of Fools (antes de romper los cristales).","color":"red"}
execute if score $rd dke.raid matches 2 run return run function dke:force/ws_crystals
execute unless score $rd dke.raid matches 1 run return run tellraw @s {"text":"La raid de Set of Fools aun no ha empezado.","color":"red"}
execute if score $rt dke.raid matches -2 run return run function dke:force/ws_rest
execute if score $rt dke.raid matches 1.. run return run scoreboard players set $rt dke.raid 1
data modify storage dke:raid q set value []
scoreboard players set $rq dke.raid 0
execute as @e[tag=dke.raider] run data merge entity @s {DeathLootTable:"minecraft:empty"}
kill @e[tag=dke.raider]
# Ultimate v172: tambien el warden/wither de la oleada (sin reliquia) / ejecutor: jugador / forzar: /function dke:force/wave_skip
function dke:raid/bs_kill
kill @e[type=minecraft:vex,predicate=dke:dragon_lair]
tellraw @s [{"text":"Oleada ","color":"gold"},{"score":{"name":"$rw","objective":"dke.raid"}},{"text":"/7 saltada","color":"gold"}]
execute if score $rw dke.raid matches 7.. run function dke:force/ws_last
