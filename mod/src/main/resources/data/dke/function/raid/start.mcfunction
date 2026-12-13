# Empieza la raid (v303: automaticamente al abrirse Set of Fools, ya sin aldeano; o /function dke:force/raid): ataques de torre espaciados y 100 ticks hasta la 1a oleada
kill @e[type=minecraft:villager,tag=dke.vil]
execute as @e[type=minecraft:marker,tag=dke.p1tgt] at @s if loaded ~ ~ ~ run fill ~-1 ~-1 ~-1 ~1 ~1 ~1 minecraft:air replace minecraft:bedrock
tag @e[type=minecraft:end_crystal,tag=dke.p1c] add dke.sof
scoreboard players set $rd dke.raid 1
# DPB mod 1.0.47: final de la raid sin empezar (RaidChest.finale) / ejecutor: servidor / forzar: function dke:force/raid
scoreboard players set $rfx dke.raid 0
scoreboard players set $rft dke.raid 0
scoreboard players set $rw dke.raid 0
# Ultimate v173: la oleada 1 empieza sola a los 100 ticks (el unico descanso previo es el ojo de la entrada) / ejecutor: servidor / forzar: function dke:force/raid
scoreboard players set $rt dke.raid 100
# Ultimate v175: cristales de torre dentro de una jaula de obsidiana hasta liberar al wither / ejecutor: servidor / forzar: function dke:raid/cg_on
function dke:raid/cg_on
scoreboard players set $rq dke.raid 0
data modify storage dke:raid q set value []
scoreboard players set $ra dke.raid 0
scoreboard players set $rtot dke.raid 1
effect clear @a[predicate=dke:dragon_lair,predicate=dke:bad_omen5] minecraft:bad_omen
# Ultimate v155: ataques de torre en Set of Fools cada 17 s
scoreboard players set $tcv dke.f1 340
# Ultimate v174: sin barra de la raid (oculta: rosa y sin nombre); la de Set of Fools cuenta las torres / ejecutor: servidor / forzar: function dke:compat/raid_bar_hide
function dke:compat/raid_bar_hide
# Ultimate v181: sin titulo RAID si la pelea viene de la invocacion nueva ($go dke.si 1, si/sof) / ejecutor: servidor / forzar: function dke:force/raid
execute if score $go dke.si matches 1 run return 0
title @a[predicate=dke:dragon_lair] times 10 70 20
title @a[predicate=dke:dragon_lair] subtitle {"text":"7 oleadas","color":"gray"}
title @a[predicate=dke:dragon_lair] title {"text":"RAID","color":"dark_red","bold":true}
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:event.raid.horn hostile @s ~ ~ ~ 1 1
# DPB mod 1.0.20: sin jefe pendiente de invocar ($rbs, raid/bs_sum) / ejecutor: servidor / forzar: function dke:raid/start
scoreboard players set $rbs dke.raid 0
# DPB mod 1.0.34: tambien la cuenta del orbe del jefe (raid/bs_sum) / ejecutor: servidor / forzar: /dpb skip wave
scoreboard players set $rbt dke.raid 0
