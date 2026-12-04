# Ultimate v127: grieta a 3,9 de alto (centro de la X grande). Antes v126: abre la grieta en el aire en el cruce de las espadas (dura 3 s). Ejecutor: marcador dke.ui.c (rotado como el eje). Forzar: /function dke:force/ugly_impact
summon minecraft:marker ~ ~3.9 ~ {Tags:["dke.ui.rift","dke.ui.rnew"]}
execute as @e[type=minecraft:marker,tag=dke.ui.rnew] store result entity @s Rotation[0] float 1 run scoreboard players get $yaw dke.ui
scoreboard players set @e[type=minecraft:marker,tag=dke.ui.rnew] dke.ui 0
tag @e[type=minecraft:marker,tag=dke.ui.rnew] remove dke.ui.rnew
playsound minecraft:block.end_portal.spawn hostile @a[distance=..64] ~ ~ ~ 0.7 1.6
playsound minecraft:block.glass.break hostile @a[distance=..64] ~ ~ ~ 2 0.5
