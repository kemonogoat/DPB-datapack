# Ultimate v211: EYE DASH: quita el ojo, las ruedas y los cuadrados; fin del ataque / ejecutor: cualquiera / forzar: /function dke:edh/clean
kill @e[type=minecraft:item_display,tag=dke.edh.e]
kill @e[type=minecraft:marker,tag=dke.edh.w]
kill @e[type=minecraft:block_display,tag=dke.edh.d]
kill @e[type=minecraft:marker,tag=dke.edh.tmp]
tag @a remove dke.edh.ph
scoreboard players set $on dke.edh 0
scoreboard players set $eha dke.edh 0
