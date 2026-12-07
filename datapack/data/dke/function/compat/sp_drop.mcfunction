# Ultimate v34: el drop: el pilar y los ojos se funden (flash) y aparece el dragon con una lluvia de rayos; ya no caen mas
kill @e[type=minecraft:marker,tag=dke.sp.e]
kill @e[type=minecraft:marker,tag=dke.sp.pv]
kill @e[type=minecraft:item_display,tag=dke.sp.pil]
kill @e[type=minecraft:item_display,tag=dke.sp.eye]
kill @e[type=minecraft:item_display,tag=dke.sp.bm]
execute in minecraft:the_end positioned 0 66 0 run particle minecraft:flash ~ ~10 ~ 3 8 3 0 6 force @a[distance=..200]
execute in minecraft:the_end positioned 0 66 0 run particle minecraft:explosion_emitter ~ ~8 ~ 4 6 4 0 10 force @a[distance=..200]
execute in minecraft:the_end positioned 0 66 0 run particle minecraft:end_rod ~ ~14 ~ 3 10 3 0.5 120 force @a[distance=..200]
playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] 0 66 0 8 0.7
# Ultimate v1: el drop: muchos rayos a la vez (y ya no caen mas); el emisor de lasers se detiene y los que quedan siguen hacia fuera
execute in minecraft:the_end positioned 0 64 0 run summon minecraft:marker ~ ~ ~ {Tags:["dke.stb2"]}
execute in minecraft:the_end positioned 0 64 0 run summon minecraft:marker ~ ~ ~ {Tags:["dke.stb2"]}
execute in minecraft:the_end positioned 0 64 0 run summon minecraft:marker ~ ~ ~ {Tags:["dke.stb2"]}
execute in minecraft:the_end positioned 0 64 0 run summon minecraft:marker ~ ~ ~ {Tags:["dke.stb2"]}
execute in minecraft:the_end positioned 0 64 0 run summon minecraft:marker ~ ~ ~ {Tags:["dke.stb2"]}
execute in minecraft:the_end positioned 0 64 0 run summon minecraft:marker ~ ~ ~ {Tags:["dke.stb2"]}
execute in minecraft:the_end positioned 0 64 0 run summon minecraft:marker ~ ~ ~ {Tags:["dke.stb2"]}
execute in minecraft:the_end positioned 0 64 0 run summon minecraft:marker ~ ~ ~ {Tags:["dke.stb2"]}
execute in minecraft:the_end positioned 0 64 0 run summon minecraft:marker ~ ~ ~ {Tags:["dke.stb2"]}
execute in minecraft:the_end positioned 0 64 0 run summon minecraft:marker ~ ~ ~ {Tags:["dke.stb2"]}
execute in minecraft:the_end positioned 0 64 0 run summon minecraft:marker ~ ~ ~ {Tags:["dke.stb2"]}
execute in minecraft:the_end positioned 0 64 0 run summon minecraft:marker ~ ~ ~ {Tags:["dke.stb2"]}
execute in minecraft:the_end positioned 0 64 0 run summon minecraft:marker ~ ~ ~ {Tags:["dke.stb2"]}
execute in minecraft:the_end positioned 0 64 0 run summon minecraft:marker ~ ~ ~ {Tags:["dke.stb2"]}
execute in minecraft:the_end positioned 0 64 0 run summon minecraft:marker ~ ~ ~ {Tags:["dke.stb2"]}
execute in minecraft:the_end positioned 0 64 0 run summon minecraft:marker ~ ~ ~ {Tags:["dke.stb2"]}
execute in minecraft:the_end run spreadplayers 0 0 5 42 false @e[type=minecraft:marker,tag=dke.stb2]
execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.stb2] at @s unless entity @a[distance=..6,limit=1] positioned over motion_blocking run function dke:compat/neon_bolt
kill @e[type=minecraft:marker,tag=dke.stb2]
