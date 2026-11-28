# Ultimate v155: el dragon sale del portal: deja de estar oculto en y=-50 (tag dke.p1dsc), se hace visible y ruge / ejecutor: dragon dke.p1pre / forzar: automatico (s4, tick 20)
tag @s add dke.p1dsc
data modify entity @s Invisible set value 0b
data modify entity @s DragonPhase set value 10
execute at @e[type=minecraft:marker,tag=dke.p1gw,limit=1] run tp @s ~ ~ ~
execute at @s run particle minecraft:explosion_emitter ~ ~ ~ 0 0 0 0 1 force @a[distance=..200]
execute at @s run particle minecraft:reverse_portal ~ ~ ~ 3 1 3 1 200 force @a[distance=..200]
execute at @s run playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 8 0.8 0.6
execute at @s run playsound minecraft:entity.ender_dragon.flap hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.7 0.4
