execute as @e[type=minecraft:end_crystal,predicate=dke:dragon_lair] run data modify entity @s Invulnerable set value 0b
# Ultimate v210: desinstalar: regenera las zonas pendientes, quita la carga forzada de la copia y sus marcadores (los bloques de la copia quedan en x 416..607) / ejecutor: servidor / forzar: /function dke:uninstall
function dke:rg/clean
execute in minecraft:the_end run forceload remove 416 -96 607 95
scoreboard objectives remove dke.rg
scoreboard objectives remove dke.rgid
scoreboard players reset $$dke.global
scoreboard players reset $$dke.total
execute as @e run function dke:reset_scores
scoreboard objectives remove dke.time
scoreboard objectives remove dke.time.sound
scoreboard objectives remove dke.time.generic
scoreboard objectives remove dke.time.meteors
scoreboard objectives remove dke.cooldown
scoreboard objectives remove dke.state
scoreboard objectives remove dke.alive
scoreboard objectives remove dke.success
scoreboard objectives remove dke.temp
scoreboard objectives remove dke.edk
scoreboard objectives remove dke.difficulty
scoreboard objectives remove dke.has_end_crystals
scoreboard objectives remove dke.type
scoreboard objectives remove dke.next_type
scoreboard objectives remove dke.count
scoreboard objectives remove dke.health
scoreboard objectives remove dke.player_health
scoreboard objectives remove dke.ability_1
scoreboard objectives remove dke.ability_2
scoreboard objectives remove dke.ability_3
scoreboard objectives remove dke.pickaxe_count
scoreboard objectives remove dke.w_stick
scoreboard objectives remove dke.pickaxe
scoreboard objectives remove dke.anchor_id
kill @e[tag=dke.crystal]
kill @e[tag=dke.cloud]
kill @e[tag=dke.mob]
kill @e[tag=dke.requires_dragon]
kill @e[tag=dke.hat]
