# Ultimate v34: el drop: el pilar y los ojos se funden (flash) y aparece el dragon con una lluvia de rayos; ya no caen mas
kill @e[type=minecraft:marker,tag=dke.sp.e]
kill @e[type=minecraft:marker,tag=dke.sp.pv]
kill @e[type=minecraft:item_display,tag=dke.sp.pil]
kill @e[type=minecraft:item_display,tag=dke.sp.eye]
kill @e[type=minecraft:item_display,tag=dke.sp.bm]
# DPB mod 1.0.44: explosion de la intro de Prime = capturas/prime explosion intro.png (cupula violeta electrica, orbitas rosas, nucleo naranja; dpbvfx lines pdome) en vez de particulas vanilla; apaga las auras de los 12 ojos / ejecutor: global (compat/seq_run qt 1976) / forzar: /dpbvfx lines pdome 0 76 0 22 0 b04cff 70
execute in minecraft:the_end positioned 0 66 0 run dpbvfx lines pdome ~ ~10 ~ 22 0 b04cff 70
dpbvfx orb spe0 off ~ ~ ~ b04cff 1 1 1
dpbvfx orb spe1 off ~ ~ ~ b04cff 1 1 1
dpbvfx orb spe2 off ~ ~ ~ b04cff 1 1 1
dpbvfx orb spe3 off ~ ~ ~ b04cff 1 1 1
dpbvfx orb spe4 off ~ ~ ~ b04cff 1 1 1
dpbvfx orb spe5 off ~ ~ ~ b04cff 1 1 1
dpbvfx orb spe6 off ~ ~ ~ b04cff 1 1 1
dpbvfx orb spe7 off ~ ~ ~ b04cff 1 1 1
dpbvfx orb spe8 off ~ ~ ~ b04cff 1 1 1
dpbvfx orb spe9 off ~ ~ ~ b04cff 1 1 1
dpbvfx orb spe10 off ~ ~ ~ b04cff 1 1 1
dpbvfx orb spe11 off ~ ~ ~ b04cff 1 1 1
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
