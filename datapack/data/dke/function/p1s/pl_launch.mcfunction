# Ultimate v155: crea la perla de ender de una torre: sprite 2D del item (1 pixel de grosor) que gira; guarda inicio (dke.rsx/rsy/rsz) y final a 3 bloques del centro (dke.rex/rey/rez) / ejecutor: marcador dke.rpl de la torre / forzar: execute as @e[tag=dke.rpl] at @s run function dke:p1s/pl_launch
summon minecraft:item_display ~ ~ ~ {Tags:["dke.p1s","dke.rpe","dke.rpi"],item:{id:"minecraft:ender_pearl",count:1},item_display:"fixed",billboard:"fixed",brightness:{block:15,sky:15},teleport_duration:1,view_range:4f,Glowing:1b,glow_color_override:11141375,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[3f,3f,3f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=dke.rpi,limit=1] run function dke:p1s/pl_init
playsound minecraft:entity.ender_pearl.throw hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 0.6 0.3
playsound minecraft:entity.enderman.teleport hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.5 0.2
particle minecraft:reverse_portal ~ ~ ~ 0.5 0.5 0.5 0.4 60 force @a[distance=..160]
