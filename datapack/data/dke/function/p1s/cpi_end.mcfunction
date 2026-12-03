# Ultimate v189: la estrella y el eco chocan en el ojo: golpe de siempre (dke:music.cp_intro), explosion, se borra la intro y empieza Chaos Prison al instante; el gateway se abre en el centro al empezar (gw_tick) / ejecutor: servidor (s3 tick 211) / forzar: automatico
execute as @e[type=minecraft:marker,tag=dke.cpc,limit=1] at @s run function dke:p1s/star_break
execute as @a[predicate=dke:music_zone] at @s run playsound dke:music.cp_intro music @s ~ ~ ~ 1 1 1
kill @e[type=minecraft:marker,tag=dke.p1gw]
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.p1s","dke.p1gw"]}
execute unless entity @e[type=minecraft:marker,tag=dke.p1gw] at @e[type=minecraft:marker,tag=dke.p1tgt,limit=1] run summon minecraft:marker ~ ~2 ~ {Tags:["dke.p1s","dke.p1gw"]}
scoreboard players set $gwt dke.p1s 0
kill @e[type=minecraft:item_display,tag=dke.p1orb]
kill @e[type=minecraft:item_display,tag=dke.p1star]
kill @e[type=minecraft:item_display,tag=dke.cptr]
kill @e[type=minecraft:item_display,tag=dke.cpk]
kill @e[type=minecraft:marker,tag=dke.cpc]
kill @e[type=minecraft:marker,tag=dke.ptw]
tag @e[type=minecraft:ender_dragon] remove dke.p1dsc
execute at @e[type=minecraft:marker,tag=dke.p1tgt,limit=1] run tp @e[type=minecraft:ender_dragon,tag=dke.p1pre,limit=1] ~ ~ ~
execute as @e[type=minecraft:ender_dragon,tag=dke.p1pre,limit=1] at @s run function dke:p1s/chaos_begin
execute as @e[type=minecraft:ender_dragon,tag=dke.started,scores={dke.phase=1},limit=1] at @s run particle minecraft:reverse_portal ~ ~ ~ 3 1 3 1 200 force @a[distance=..200]
execute as @e[type=minecraft:ender_dragon,tag=dke.started,scores={dke.phase=1},limit=1] at @s run playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 8 0.8 0.6
kill @e[type=minecraft:marker,tag=dke.p1tgt]
