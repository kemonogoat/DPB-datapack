# Chimera ha muerto (o se limpia): vuelve Crystal Raid y el dragon puede morir otra vez
function dke:cb/clear_ents
execute as @e[type=minecraft:marker,tag=dke.cb.fr] at @s run function dke:cb/fr_clear
kill @e[type=minecraft:marker,tag=dke.cb.fr]
function dke:compat/raid_bar_hide
bossbar set dke:raid max 1
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run data modify entity @s NoAI set value 0b
scoreboard players set $st dke.cb 0
scoreboard players set $pause dke.cb 0
scoreboard players set $m8 dke.cb 0
scoreboard players set $crcd dke.cr 100
title @a[predicate=dke:dragon_lair] actionbar {"text":"CHIMERA BLAZE DEFEATED","color":"gold","bold":true}
function dke:cb/mus_end
execute if score $dhid dke.cb matches 1 run function dke:cb/dr_show
