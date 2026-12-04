# Ultimate v184: final: el mod crea el dragon y los pilares con cristales (/end_island dpb_summon); quedan solo los 4 cristales N/E/S/O, que aparecen con una explosion; $go hace que p1s/begin empiece la raid sin el ojo / ejecutor: servidor / forzar: function dke:si/finish
function dke:si/kill
scoreboard players set $si dke.si 0
scoreboard players set $t dke.si 0
scoreboard players set $go dke.si 1
function dke:si/cmd {c:"end_island dpb_summon"}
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
