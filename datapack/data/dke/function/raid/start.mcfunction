# Empieza la raid (v303: automaticamente al abrirse Set of Fools, ya sin aldeano; o /function dke:force/raid): ataques de torre espaciados y 100 ticks hasta la 1a oleada
kill @e[type=minecraft:villager,tag=dke.vil]
execute as @e[type=minecraft:marker,tag=dke.p1tgt] at @s if loaded ~ ~ ~ run fill ~-1 ~-1 ~-1 ~1 ~1 ~1 minecraft:air replace minecraft:bedrock
tag @e[type=minecraft:end_crystal,tag=dke.p1c] add dke.sof
scoreboard players set $rd dke.raid 1
scoreboard players set $rw dke.raid 0
# Ultimate v157: (v172: ya no empieza sola: descanso con ojo, abajo)
scoreboard players set $rq dke.raid 0
data modify storage dke:raid q set value []
function dke:raid/fb_kill
# Ultimate v172: antes de la oleada 1 hay descanso activo: ojo de ender en el centro; al golpearlo o dispararle empieza la oleada 1 (sigue welcome) / ejecutor: servidor / forzar: function dke:force/raid
scoreboard players set $rt dke.raid -2
function dke:raid/fb_spawn
scoreboard players set $ra dke.raid 0
scoreboard players set $rtot dke.raid 1
effect clear @a[predicate=dke:dragon_lair,predicate=dke:bad_omen5] minecraft:bad_omen
# Ultimate v155: ataques de torre en Set of Fools cada 17 s
scoreboard players set $tcv dke.f1 340
bossbar set dke:raid name {"text":"Set of Fools - Raid","color":"red"}
bossbar set dke:raid color red
bossbar set dke:raid style progress
bossbar set dke:raid max 1
bossbar set dke:raid value 0
title @a[predicate=dke:dragon_lair] times 10 70 20
title @a[predicate=dke:dragon_lair] subtitle {"text":"7 oleadas","color":"gray"}
title @a[predicate=dke:dragon_lair] title {"text":"RAID","color":"dark_red","bold":true}
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:event.raid.horn hostile @s ~ ~ ~ 1 1
