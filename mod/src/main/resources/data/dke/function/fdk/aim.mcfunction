# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# Ultimate v207: marcador dke.fdk.$(tg)$(i) en el eje de la torre dke.fdk.v$(v), a la altura del disco $(i) / ejecutor: global (fdk/aim_s) / forzar: /function dke:force/furious_disk
$kill @e[type=minecraft:marker,tag=dke.fdk.$(tg)$(i)]
$execute as @e[type=minecraft:marker,tag=dke.fdk.v$(v),limit=1] at @s run summon minecraft:marker ~ ~ ~ {Tags:["dke.fdk.$(tg)","dke.fdk.$(tg)$(i)"]}
$execute store result score $y dke.fdk run data get entity @e[type=minecraft:marker,tag=dke.fdk.c$(i),limit=1] Pos[1] 100
$execute store result entity @e[type=minecraft:marker,tag=dke.fdk.$(tg)$(i),limit=1] Pos[1] double 0.01 run scoreboard players get $y dke.fdk
