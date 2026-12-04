# Ultimate v171: tambien quita el ojo del inicio (kill @e[tag=dke.gsh])
# Fin de la subfase (nueva pelea, secuencia del huevo o dragon desaparecido)
# si el dragon se quedo en la fase 1 "¿?" (recarga, interruptor apagado...), pasa a la Chaos Prison normal
execute as @e[type=minecraft:ender_dragon,scores={dke.phase=0}] run function dke:p1s/fix
scoreboard players set $p1s dke.compat 0
scoreboard players set $p1w dke.compat 0
kill @e[tag=dke.gsh]
function dke:raid/stop
function dke:music/p1m_stop
kill @e[tag=dke.p1s]
scoreboard players set $tcv dke.f1 20
tag @e[type=minecraft:end_crystal,tag=dke.p1c] remove dke.p1c
tag @e[type=minecraft:end_crystal,tag=dke.sof] remove dke.sof
tag @e[type=minecraft:end_crystal,tag=dke.sof0] remove dke.sof0
tag @e[type=minecraft:end_crystal,tag=dke.sof1] remove dke.sof1
tag @e[type=minecraft:end_crystal,tag=dke.sof2] remove dke.sof2
tag @e[type=minecraft:end_crystal,tag=dke.sof3] remove dke.sof3
execute as @e[type=minecraft:ender_dragon,tag=dke.p1pre] run data modify entity @s Invisible set value 0b
execute as @e[type=minecraft:ender_dragon,tag=dke.p1pre] run data modify entity @s Silent set value 0b
tag @e[type=minecraft:ender_dragon,tag=dke.p1pre] remove dke.p1pre
# Ultimate v155: quita la marca de bajada por el portal / ejecutor: servidor / forzar: function dke:p1s/reset
tag @e[type=minecraft:ender_dragon] remove dke.p1dsc

# Ultimate v179: quita las reliquias de la raid (fragmento/estrella) / ejecutor: servidor / forzar: function dke:p1s/reset
kill @e[type=minecraft:item_display,tag=dke.rbr]
