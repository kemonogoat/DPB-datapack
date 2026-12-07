# DPB mod 1.0.2g: SALTA la raid de verdad: funciona tambien antes de la primera oleada; borra mobs (con jinetes y vexes), cola, rayos de aparicion, warden/wither y descansos pendientes y da la raid por superada (victoria normal: cristales vulnerables, musica final). Antes podian seguir saliendo mobs de la cola o de un descanso a medias / ejecutor: jugador / forzar: /function dke:force/raid_skip
execute unless score $p1s dke.compat matches 1 run return run tellraw @s {"text":"Solo funciona durante Set of Fools (antes de romper los cristales).","color":"red"}
execute if score $rd dke.raid matches 2 run return run tellraw @s {"text":"La raid ya esta superada: rompe los cristales.","color":"red"}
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
scoreboard players set $ra dke.raid 0
function dke:raid/victory
function dke:music/rm_set
tellraw @s {"text":"Raid saltada: rompe los cristales.","color":"gold"}
