# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# Ultimate v216: devuelve el magma a su bloque, quita el volcan y las columnas de fuego / ejecutor: global / forzar: /function dke:force/furious_eye_dash
# Ultimate v211: EYE DASH: quita el ojo, las ruedas y los cuadrados; fin del ataque / ejecutor: cualquiera / forzar: /function dke:edh/clean
execute as @e[type=minecraft:marker,tag=dke.edh.mg] at @s run function dke:edh/mg_rv
kill @e[type=minecraft:marker,tag=dke.edh.fc]
kill @e[type=minecraft:item_display,tag=dke.edh.e]
kill @e[type=minecraft:marker,tag=dke.edh.w]
kill @e[type=minecraft:block_display,tag=dke.edh.d]
kill @e[type=minecraft:marker,tag=dke.edh.tmp]
tag @a remove dke.edh.ph
scoreboard players set $on dke.edh 0
scoreboard players set $eha dke.edh 0
