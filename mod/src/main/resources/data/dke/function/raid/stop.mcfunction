# Limpieza (reset de p1s, begin, to_s2): sin raid, sin barra, jugadores otra vez en supervivencia y los illagers/mobs restantes desaparecen sin botin
scoreboard players set $rd dke.raid 0
scoreboard players set $va dke.raid 0
kill @e[type=minecraft:villager,tag=dke.vil]
# se quita la jaula de bedrock (solo bedrock; el marcador del dragon sigue existiendo hasta el reset)
execute as @e[type=minecraft:marker,tag=dke.p1tgt] at @s if loaded ~ ~ ~ run fill ~-1 ~-1 ~-1 ~1 ~1 ~1 minecraft:air replace minecraft:bedrock
function dke:compat/raid_bar_hide
execute as @e[tag=dke.raider] run data merge entity @s {DeathLootTable:"minecraft:empty"}
kill @e[tag=dke.raider]
kill @e[type=minecraft:vex,predicate=dke:dragon_lair]

# Ultimate v155: tambien quita la cola, los rayos de aparicion y la bola de fuego / ejecutor: servidor / forzar: function dke:raid/stop
data modify storage dke:raid q set value []
scoreboard players set $rq dke.raid 0
kill @e[type=minecraft:marker,tag=dke.rsb]
# Ultimate v172: tambien particulas del pincho, warden/wither de la raid y sus reliquias / ejecutor: servidor / forzar: function dke:raid/stop
kill @e[type=minecraft:marker,tag=dke.rso]
function dke:raid/bs_kill
# Ultimate v175: si la raid se corta, se quita la jaula de obsidiana / ejecutor: servidor / forzar: function dke:raid/stop
execute unless score $cv dke.raid matches 1 run function dke:raid/cg_off
scoreboard players set $rr dke.raid 0
# DPB mod 1.0.20: sin jefe pendiente de invocar ($rbs, raid/bs_sum) / ejecutor: servidor / forzar: function dke:raid/stop
scoreboard players set $rbs dke.raid 0
# DPB mod 1.0.34: tambien la cuenta del orbe del jefe (raid/bs_sum) / ejecutor: servidor / forzar: /dpb skip wave
scoreboard players set $rbt dke.raid 0
