# Ultimate v160: se le saca el fragmento de eco al warden (sale de su pecho, dke.p1sh + dke.p1nw) y suena warden.roar / ejecutor: warden dke.p1wd / forzar: automatico (s3 tick 40)
summon minecraft:item_display ~ ~1.7 ~ {Tags:["dke.p1s","dke.p1orb","dke.p1sh","dke.p1nw"],item:{id:"minecraft:echo_shard",count:1},item_display:"fixed",billboard:"center",brightness:{block:15,sky:15},teleport_duration:40,view_range:4f,Glowing:1b,glow_color_override:4235519,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[3.5f,3.5f,3.5f],right_rotation:[0f,0f,0f,1f]}}
particle minecraft:sculk_soul ~ ~1.7 ~ 0.3 0.3 0.3 0.2 40 force @a[distance=..200]
particle minecraft:flash ~ ~1.7 ~ 0 0 0 0 1 force @a[distance=..200]
function dke:p1s/roar
playsound minecraft:block.sculk_shrieker.shriek hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.7 0.3
