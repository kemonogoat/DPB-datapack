# DPB mod 1.0.69: parte de UGLY IMPACT (Prime)
# una repeticion: elige jugador al azar, crea el centro en el suelo bajo el y dos espadas a 7,2 bloques a cada lado
tag @a remove dke.ui.hit
kill @e[type=minecraft:marker,tag=dke.ui.c]
kill @e[type=minecraft:item_display,tag=dke.ui.sw]
scoreboard players set $t dke.ui 0
scoreboard players add $n dke.ui 1
tag @r[predicate=dke:dragon_lair,gamemode=!spectator] add dke.ui.tg
execute as @a[tag=dke.ui.tg,limit=1] at @s positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.ui.c"]}
tag @a remove dke.ui.tg
execute unless entity @e[type=minecraft:marker,tag=dke.ui.c,limit=1] run return run function dke:ui/end
execute store result score $yaw dke.ui run random value 0..359
scoreboard players operation $yaw2 dke.ui = $yaw dke.ui
scoreboard players add $yaw2 dke.ui 180
scoreboard players operation $yaw2 dke.ui %= #360 dke.ui
execute store result entity @e[type=minecraft:marker,tag=dke.ui.c,limit=1] Rotation[0] float 1 run scoreboard players get $yaw dke.ui
execute as @e[type=minecraft:marker,tag=dke.ui.c,limit=1] at @s rotated as @s run function dke:ui/wait
playsound minecraft:block.beacon.power_select hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 0.6
