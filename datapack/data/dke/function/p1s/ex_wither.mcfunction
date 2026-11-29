# Ultimate v160: se le saca la estrella del nether al wither (dke.p1ns + dke.p1nw) y suena wither.ambient / ejecutor: wither dke.p1wt / forzar: automatico (s3 tick 50)
summon minecraft:item_display ~ ~2.3 ~ {Tags:["dke.p1s","dke.p1orb","dke.p1ns","dke.p1nw"],item:{id:"minecraft:nether_star",count:1},item_display:"fixed",billboard:"center",brightness:{block:15,sky:15},teleport_duration:30,view_range:4f,Glowing:1b,glow_color_override:16777215,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[4f,4f,4f],right_rotation:[0f,0f,0f,1f]}}
particle minecraft:end_rod ~ ~2.3 ~ 0.3 0.3 0.3 0.2 40 force @a[distance=..200]
particle minecraft:flash ~ ~2.3 ~ 0 0 0 0 1 force @a[distance=..200]
function dke:p1s/wither
playsound minecraft:block.beacon.deactivate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.6 0.3
