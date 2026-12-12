# dke:trilinear/end (as marcador) El cubo se desvanece (paredes, techo y cremas se borran) y el transito vuelve a ser libre
kill @e[type=minecraft:item_display,tag=tl_ball]
kill @e[type=minecraft:item_display,tag=tl_surf]
particle minecraft:end_rod ~ ~20 ~ 30 25 30 0.3 120 force
scoreboard players set #run ender_tri 0
kill @s
