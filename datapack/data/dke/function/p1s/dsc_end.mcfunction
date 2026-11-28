# Ultimate v155: el dragon llega al centro: se cierra el portal y empieza la Chaos Prison (chaos_begin, con su intro) / ejecutor: servidor (s4, tick 80) / forzar: function dke:p1s/dsc_end
execute as @e[type=minecraft:marker,tag=dke.p1gw] at @s run particle minecraft:reverse_portal ~ ~ ~ 4 0.5 4 1.5 200 force @a[distance=..200]
execute as @e[type=minecraft:marker,tag=dke.p1gw] at @s run playsound minecraft:block.respawn_anchor.deplete hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.5 0.4
kill @e[type=minecraft:marker,tag=dke.p1gw]
tag @e[type=minecraft:ender_dragon] remove dke.p1dsc
execute at @e[type=minecraft:marker,tag=dke.p1tgt,limit=1] run tp @e[type=minecraft:ender_dragon,tag=dke.p1pre,limit=1] ~ ~ ~
execute as @e[type=minecraft:ender_dragon,tag=dke.p1pre,limit=1] at @s run function dke:p1s/chaos_begin
kill @e[type=minecraft:marker,tag=dke.p1tgt]
