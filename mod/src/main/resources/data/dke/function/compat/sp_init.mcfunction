kill @e[type=minecraft:marker,tag=dke.sp.e]
kill @e[type=minecraft:marker,tag=dke.sp.pv]
kill @e[type=minecraft:item_display,tag=dke.sp.pil]
kill @e[type=minecraft:item_display,tag=dke.sp.eye]
summon minecraft:marker ~ ~ ~ {Tags:["dke.sp.e"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.sp.pv"]}
scoreboard players set #pil dke.compat 0
scoreboard players set #pc dke.compat 0
