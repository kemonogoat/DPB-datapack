# Victoria (7 oleadas): se pueden volver a poner/quitar bloques, los cristales dejan de ser invulnerables y hay que DESTRUIRLOS para que empiece la Chaos Prison (p1s/s1 lo detecta)
scoreboard players set $rd dke.raid 2
function dke:compat/raid_bar_hide
gamemode survival @a[tag=dke.rsv]
gamemode survival @a[gamemode=adventure,predicate=dke:dragon_lair]
tag @a remove dke.rsv
kill @e[type=minecraft:vex,predicate=dke:dragon_lair]
execute as @e[type=minecraft:end_crystal,tag=dke.p1c] run data modify entity @s Invulnerable set value 0b
title @a[predicate=dke:dragon_lair] times 10 70 20
title @a[predicate=dke:dragon_lair] subtitle {"text":"Destruye los cristales","color":"light_purple"}
title @a[predicate=dke:dragon_lair] title {"text":"RAID SUPERADA","color":"gold","bold":true}
# Ultimate v154: outro de Set of Fools (corte directo) / ejecutor: servidor / forzar: function dke:force/raid_skip
function dke:music/rm_set9
effect give @a[predicate=dke:dragon_lair] minecraft:darkness 8 0 true
