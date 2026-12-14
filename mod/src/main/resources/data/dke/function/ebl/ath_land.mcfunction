# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0: el hacha lanzada llega al suelo: se pone en C (marcador dke.ebl.c con su id) con la pose del hacha clavada (ebl/axe_s), interpolada en 1 tick / ejecutor: item_display dke.ebl.ath / forzar: /function dke:force/ender_blade
scoreboard players operation $k dke.ebl = @s dke.ebl
execute as @e[type=minecraft:marker,tag=dke.ebl.c] if score @s dke.ebl = $k dke.ebl run tag @s add dke.ebl.tg
execute at @e[type=minecraft:marker,tag=dke.ebl.tg,limit=1] run tp @s ~ ~ ~
tag @e[type=minecraft:marker,tag=dke.ebl.tg] remove dke.ebl.tg
data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:{angle:2.6319f,axis:[1f,0f,0f]},right_rotation:{angle:1.5708f,axis:[0f,1f,0f]},scale:[8.4375f,8.4375f,8.4375f],translation:[0f,4.74f,-3.75f]}}
