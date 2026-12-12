# Entrada epica de cada fase: titulo morado cada vez mas amenazante + sonidos. Se ejecuta como el dragon.
title @a[predicate=dke:dragon_lair] times 10 80 25
execute if score @s dke.phase matches 1 run title @a[predicate=dke:dragon_lair] subtitle {"text":""}
execute if score @s dke.phase matches 1 run title @a[predicate=dke:dragon_lair] title {"text":"> CHAOS PRISON <","color":"#D8B4FE","bold":true}
execute if score @s dke.phase matches 1 as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.ender_dragon.growl hostile @s ~ ~ ~ 4 0.6
execute if score @s dke.phase matches 1 as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:block.end_portal.spawn hostile @s ~ ~ ~ 2 0.7


execute if score @s dke.phase matches 3 run title @a[predicate=dke:dragon_lair] subtitle {"text":""}
execute if score @s dke.phase matches 3 run title @a[predicate=dke:dragon_lair] title {"text":">>> ENDER DRAGON PRIME <<<","color":"#8E24FF","bold":true}
execute if score @s dke.phase matches 3 as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.lightning_bolt.thunder hostile @s ~ ~ ~ 4 0.6
execute if score @s dke.phase matches 3 as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.wither.spawn hostile @s ~ ~ ~ 3 0.5
execute if score @s dke.phase matches 3 as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.warden.sonic_boom hostile @s ~ ~ ~ 2 0.6
execute if predicate dke:chance40 if score @s dke.phase matches 3 as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.ender_dragon.growl hostile @s ~ ~ ~ 2 0.4

execute if score @s dke.phase matches 4 run title @a[predicate=dke:dragon_lair] times 10 100 30
execute if score @s dke.phase matches 4 run title @a[predicate=dke:dragon_lair] subtitle {"text":""}
execute if score @s dke.phase matches 4 run title @a[predicate=dke:dragon_lair] title {"text":">>>> THE FINAL ROAR <<<<","color":"dark_purple","bold":true}
execute if score @s dke.phase matches 4 as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.ender_dragon.death hostile @s ~ ~ ~ 4 0.5
execute if score @s dke.phase matches 4 as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.lightning_bolt.thunder hostile @s ~ ~ ~ 4 0.5
execute if score @s dke.phase matches 4 as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.warden.heartbeat hostile @s ~ ~ ~ 4 0.6
execute if score @s dke.phase matches 4 as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.warden.sonic_boom hostile @s ~ ~ ~ 2 0.5
