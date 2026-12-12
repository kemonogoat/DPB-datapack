# Ultimate v157: SALTA la oleada actual de Set of Fools. Oleada en curso: quita sus mobs (sin botin) y la cola -> descanso de 15 s (o victoria en la 7). En un descanso: empieza ya la siguiente. En la oleada 7 (o con la raid superada) ademas rompe los 4 cristales -> outro, ojo de ender (v160), gateway e intro de la Chaos Prison / ejecutor: jugador / forzar: /function dke:force/wave_skip
execute unless score $p1s dke.compat matches 1 run return 0
execute if score $rd dke.raid matches 2 run return run function dke:force/ws_crystals
execute unless score $rd dke.raid matches 1 run return 0
execute if score $rt dke.raid matches 1.. run return run scoreboard players set $rt dke.raid 1
data modify storage dke:raid q set value []
scoreboard players set $rq dke.raid 0
execute as @e[tag=dke.raider] run data merge entity @s {DeathLootTable:"minecraft:empty"}
kill @e[tag=dke.raider]
# Ultimate v172: tambien el warden/wither de la oleada (sin reliquia) / ejecutor: jugador / forzar: /function dke:force/wave_skip
function dke:raid/bs_kill
# DPB mod 1.0.20: tambien la invocacion pendiente del warden/wither (raid/bs_sum) / ejecutor: servidor / forzar: esta funcion
scoreboard players set $rbs dke.raid 0
# DPB mod 1.0.34: tambien la cuenta del orbe del jefe (raid/bs_sum) / ejecutor: servidor / forzar: /dpb skip wave
scoreboard players set $rbt dke.raid 0
kill @e[type=minecraft:vex,predicate=dke:dragon_lair]
execute if score $rw dke.raid matches 7.. run function dke:force/ws_last
