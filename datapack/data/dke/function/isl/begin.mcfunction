# Ultimate v163: ISLA JARDIN: arranque comun del anillo ($md 1 pasto / 2 end stone): carga los chunks de la isla y prepara el marcador que gira / ejecutor: servidor / forzar: function dke:isl/green
execute in minecraft:the_end run forceload add -144 -144 -1 143
execute in minecraft:the_end run forceload add 0 -144 143 143
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=dke.isl.c]
execute in minecraft:the_end run summon minecraft:marker 0 0 0 {Tags:["dke.isl.c"]}
# radio en medios bloques; el pasto empieza fuera del anillo del portal
scoreboard players set $r dke.isl 18
execute if score $md dke.isl matches 2 run scoreboard players set $r dke.isl 8
# 40 ticks de espera para que carguen los chunks
scoreboard players set $w dke.isl 40
scoreboard players set $st dke.isl 1
