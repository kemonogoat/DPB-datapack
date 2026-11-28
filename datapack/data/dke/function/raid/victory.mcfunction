# Victoria (7 oleadas): se pueden volver a poner/quitar bloques, los cristales dejan de ser invulnerables y hay que DESTRUIRLOS para que empiece la Chaos Prison (p1s/s1 lo detecta)
scoreboard players set $rd dke.raid 2
gamemode survival @a[tag=dke.rsv]
gamemode survival @a[gamemode=adventure,predicate=dke:dragon_lair]
tag @a remove dke.rsv
kill @e[type=minecraft:vex,predicate=dke:dragon_lair]
execute as @e[type=minecraft:end_crystal,tag=dke.p1c] run data modify entity @s Invulnerable set value 0b
title @a[predicate=dke:dragon_lair] times 10 70 20
title @a[predicate=dke:dragon_lair] subtitle {"text":"Destruye los cristales","color":"light_purple"}
title @a[predicate=dke:dragon_lair] title {"text":"RAID SUPERADA","color":"gold","bold":true}
effect give @a[predicate=dke:dragon_lair] minecraft:darkness 8 0 true

# Ultimate v155: los 4 cristales brillan en blanco y cuentan como los mobs de la oleada (barra "Destruye los cristales", raid/tick); sigue el tema de la oleada 7 (el outro suena al romperlos, p1s/to_s2); se guarda la posicion de cada torre (dke.rpl) para las perlas / ejecutor: servidor / forzar: function dke:force/raid_skip
data modify storage dke:raid q set value []
scoreboard players set $rq dke.raid 0
function dke:raid/fb_kill
execute as @e[type=minecraft:end_crystal,tag=dke.p1c] run data modify entity @s Glowing set value 1b
kill @e[type=minecraft:marker,tag=dke.rpl]
execute as @e[type=minecraft:end_crystal,tag=dke.p1c] at @s run summon minecraft:marker ~ ~1 ~ {Tags:["dke.p1s","dke.rpl"]}
execute store result score $rtot dke.raid if entity @e[type=minecraft:end_crystal,tag=dke.p1c]
bossbar set dke:raid name {"text":"Set of Fools - Destruye los cristales","color":"white"}
bossbar set dke:raid color white
execute store result bossbar dke:raid max run scoreboard players get $rtot dke.raid
execute store result bossbar dke:raid value run scoreboard players get $rtot dke.raid
