# DPB mod 1.0.26: cuerpo de force/raid_skip sin la musica (lo usa force/monologue: antes lanzaba el tema de la oleada 7 y lo paraba en el mismo tick y se quedaba sonando) / ejecutor: jugador / forzar: /function dke:force/raid_clear
# DPB mod 1.0.2g: SALTA la raid de verdad: funciona tambien antes de la primera oleada; borra mobs (con jinetes y vexes), cola, rayos de aparicion, warden/wither y descansos pendientes y da la raid por superada (victoria normal: cristales vulnerables, musica final). Antes podian seguir saliendo mobs de la cola o de un descanso a medias / ejecutor: jugador / forzar: /function dke:force/raid_skip
execute unless score $p1s dke.compat matches 1 run return 0
execute if score $rd dke.raid matches 2 run return 0
execute unless score $rd dke.raid matches 1 run function dke:raid/start
scoreboard players set $rw dke.raid 7
scoreboard players set $rt dke.raid -1
scoreboard players set $rr dke.raid 0
data modify storage dke:raid q set value []
scoreboard players set $rq dke.raid 0
kill @e[type=minecraft:marker,tag=dke.rsb]
kill @e[type=minecraft:marker,tag=dke.rso]
kill @e[type=minecraft:marker,tag=dke.rp]
execute as @e[tag=dke.raider] on passengers run data merge entity @s {DeathLootTable:"minecraft:empty"}
execute as @e[tag=dke.raider] on passengers run tp @s ~ -400 ~
execute as @e[tag=dke.raider] run data merge entity @s {DeathLootTable:"minecraft:empty"}
execute as @e[tag=dke.raider] at @s run tp @s ~ -400 ~
kill @e[tag=dke.raider]
kill @e[type=minecraft:vex,predicate=dke:dragon_lair]
function dke:raid/bs_kill
# DPB mod 1.0.20: tambien la invocacion pendiente del warden/wither (raid/bs_sum) / ejecutor: servidor / forzar: esta funcion
scoreboard players set $rbs dke.raid 0
# DPB mod 1.0.34: tambien la cuenta del orbe del jefe (raid/bs_sum) / ejecutor: servidor / forzar: /dpb skip wave
scoreboard players set $rbt dke.raid 0
scoreboard players set $ra dke.raid 0
function dke:raid/victory
return 1
