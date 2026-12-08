# Victoria (7 oleadas): los cristales dejan de ser invulnerables y hay que DESTRUIRLOS para que empiece la Chaos Prison (p1s/s1 lo detecta)
scoreboard players set $rd dke.raid 2
# DPB mod 1.0: raid superada: el jardin queda casi arrasado (Java: dpb.island.Garden.damage) / ejecutor: servidor / forzar: /dpbhook island damage 7
dpbhook island damage 7
kill @e[type=minecraft:vex,predicate=dke:dragon_lair]
execute as @e[type=minecraft:end_crystal,tag=dke.p1c] run data modify entity @s Invulnerable set value 0b
# Ultimate v175: por si se salto la raid: quita la jaula de obsidiana / ejecutor: servidor / forzar: function dke:raid/victory
execute unless score $cv dke.raid matches 1 run function dke:raid/cg_off
title @a[predicate=dke:dragon_lair] times 10 70 20
title @a[predicate=dke:dragon_lair] subtitle {"text":"Golpea el ojo del centro","color":"light_purple"}
title @a[predicate=dke:dragon_lair] title {"text":"RAID SUPERADA","color":"gold","bold":true}
effect give @a[predicate=dke:dragon_lair] minecraft:darkness 8 0 true

# Ultimate v155: los 4 cristales brillan en blanco y cuentan como los mobs de la oleada (barra "Destruye los cristales", raid/tick); sigue el tema de la oleada 7 (el outro suena al romperlos, p1s/to_s2); (v160: sin perlas) / ejecutor: servidor / forzar: function dke:force/raid_skip
data modify storage dke:raid q set value []
scoreboard players set $rq dke.raid 0
execute as @e[type=minecraft:end_crystal,tag=dke.p1c] run data modify entity @s Glowing set value 1b
# Ultimate v160: se guardan las torres este (dke.ptw1) y oeste (dke.ptw3) para el warden y el wither de la intro de la Chaos Prison / ejecutor: servidor / forzar: function dke:force/raid_skip
kill @e[type=minecraft:marker,tag=dke.ptw]
execute as @e[type=minecraft:end_crystal,tag=dke.sof1] at @s run summon minecraft:marker ~ ~1 ~ {Tags:["dke.p1s","dke.ptw","dke.ptw1"]}
execute as @e[type=minecraft:end_crystal,tag=dke.sof3] at @s run summon minecraft:marker ~ ~1 ~ {Tags:["dke.p1s","dke.ptw","dke.ptw3"]}
execute store result score $rtot dke.raid if entity @e[type=minecraft:end_crystal,tag=dke.p1c]
# Ultimate v174: sin barra de la raid (oculta: rosa y sin nombre); la de Set of Fools cuenta las torres / ejecutor: servidor / forzar: function dke:compat/raid_bar_hide
function dke:compat/raid_bar_hide
# DPB mod 1.0.4: ya no hay que romper los 4 cristales: se van solos y el ojo del centro espera el golpe para la Chaos Prison (p1s/s1 -> to_s2) / ejecutor: servidor / forzar: function dke:force/raid_skip
execute as @e[type=minecraft:end_crystal,tag=dke.p1c] at @s run function dke:p1s/crystal_off
