# Ultimate v217: al final Chimera vuelve a volar (roam). Antes: el 3.er laser cura al dragon de golpe al 50 %, risa maligna + HA HA HA HA y todo se reanuda
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] store result entity @s Health float 0.1 run scoreboard players get $d50 dke.cb
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run data modify entity @s NoAI set value 0b
execute as @a[predicate=dke:dragon_lair] at @s run playsound dke:cb.laugh master @s ~ ~ ~ 2 0.8
title @a[predicate=dke:dragon_lair] times 5 40 15
title @a[predicate=dke:dragon_lair] title {"text":"HA HA HA HA","color":"dark_red","bold":true}
particle minecraft:heart ~ ~ ~ 0 0 0 0 1
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run particle minecraft:heart ~ ~3 ~ 4 2 4 0 40 force
scoreboard players set $pause dke.cb 0
function dke:cb/ai {c:"roam"}
