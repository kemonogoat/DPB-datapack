# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
kill @e[type=minecraft:marker,tag=dke.ebl.c]
kill @e[type=minecraft:item_display,tag=dke.ebl.d,tag=!dke.ebl.bed]
execute as @e[type=minecraft:ender_dragon,tag=dke.ebl.mark] run function dke:ebl/unmark
tag @e[tag=dke.eb.hit] remove dke.eb.hit
scoreboard players set $act dke.ebl 0
scoreboard players set $t dke.ebl 0
scoreboard players operation $ecd dke.ebl = $ecdn dke.ebl
tag @a remove dke.ebl.t
# Ultimate v143: limpia bloqueos y hachas voladoras. Ejecutor: global. Forzar: /function dke:ebl/end
tag @a remove dke.ebl.b1
tag @a remove dke.ebl.b2
tag @a remove dke.ebl.b3
tag @a remove dke.ebl.ow
scoreboard players reset @a dke.eblq
# Ultimate v148: las hachas del QTE (dke.ebx) ya no se borran aqui: viven despues del ataque. Ejecutor: ver abajo. Forzar: /function dke:force/ender_blade
scoreboard players reset @a dke.ebl
kill @e[type=minecraft:creeper,tag=dke.ebl.cre]
