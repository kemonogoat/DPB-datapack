# DPB mod 1.0.39: el inicio del dragon va en Java (/dpbhook dragonstart -> DragonTick.start) / ejecutor: el de siempre / forzar: /dpb summon
# DPB mod 1.0 (antes Ultimate v184): final: el mod crea el dragon y los pilares con cristales (/dpbhook summon); quedan solo los 4 cristales N/E/S/O, que aparecen con una explosion; $go hace que p1s/begin empiece la raid sin el ojo / ejecutor: servidor / forzar: function dke:si/finish
function dke:si/kill
scoreboard players set $si dke.si 0
scoreboard players set $t dke.si 0
scoreboard players set $go dke.si 1
dpbhook summon
# DPB mod 1.0: el dragon empieza ya (antes esperaba a tick_1s: hasta 1 s tarde); asi la oleada 1 ($rt 24 en si/sof) sale justo al acabar la melodia si_p2 (t573) / ejecutor: servidor / forzar: function dke:si/finish
execute in minecraft:the_end as @e[type=minecraft:ender_dragon,tag=!dke.started,tag=!trueEnding_mirrordragon,limit=1] run dpbhook dragonstart
tag @e[type=minecraft:end_crystal] remove dke.si.k
execute in minecraft:the_end positioned 0 64 -1000 run tag @n[type=minecraft:end_crystal,predicate=dke:dragon_lair,nbt={ShowBottom:1b}] add dke.si.k
execute in minecraft:the_end positioned 1000 64 0 run tag @n[type=minecraft:end_crystal,predicate=dke:dragon_lair,nbt={ShowBottom:1b}] add dke.si.k
execute in minecraft:the_end positioned 0 64 1000 run tag @n[type=minecraft:end_crystal,predicate=dke:dragon_lair,nbt={ShowBottom:1b}] add dke.si.k
execute in minecraft:the_end positioned -1000 64 0 run tag @n[type=minecraft:end_crystal,predicate=dke:dragon_lair,nbt={ShowBottom:1b}] add dke.si.k
# Ultimate v197: antes de quitar los cristales extra se guardan las 10 posiciones de los pilares (si/mk_pos)
execute as @e[type=minecraft:end_crystal,predicate=dke:dragon_lair,nbt={ShowBottom:1b}] at @s run function dke:si/mk_pos
execute as @e[type=minecraft:end_crystal,predicate=dke:dragon_lair,nbt={ShowBottom:1b},tag=!dke.si.k] run kill @s
execute as @e[type=minecraft:end_crystal,tag=dke.si.k] at @s run function dke:si/cr_fx
execute as @a[predicate=dke:music_zone] at @s run playsound minecraft:entity.generic.explode hostile @s ~ ~ ~ 1 0.7 1
tag @e[type=minecraft:end_crystal] remove dke.si.k
