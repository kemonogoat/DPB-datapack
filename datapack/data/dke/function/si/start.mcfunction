# Ultimate v184: empieza la animacion de invocacion: intro theme parte 1 (327 ticks) y espiral hacia el centro / ejecutor: servidor / forzar: function dke:force/summon_intro
# DPB mod 1.0.4: fuera cualquier dragon de vanilla (con el si/run abortaba y la animacion no se veia) y vanilla ya no lo vuelve a sacar
dpbhook nofight
function dke:si/kill
scoreboard players set $si dke.si 1
scoreboard players set $t dke.si 0
scoreboard players set $go dke.si 0
stopsound @a music dke:music.p1_pre
execute as @a[predicate=dke:music_zone] at @s run playsound dke:music.si_p1 music @s ~ ~ ~ 1 1 1
execute in minecraft:the_end positioned 0.5 0 0.5 positioned over motion_blocking_no_leaves run summon minecraft:marker ~ ~ ~ {Tags:["dke.si","dke.si.c"]}
