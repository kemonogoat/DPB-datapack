# Como el marcador dke.eggw, al acabar la animacion de muerte (v308): el huevo NACE (crece desde casi cero con luz y particulas) y empieza a caer despacio mientras suena glow_soul (5,8 s)
summon minecraft:block_display ~-0.5 ~-0.5 ~-0.5 {Tags:["dke.egg"],block_state:{Name:"minecraft:dragon_egg"},teleport_duration:1,interpolation_duration:1,brightness:{block:15,sky:15},Glowing:1b,glow_color_override:11141375,transformation:{translation:[0.495f,0.495f,0.495f],left_rotation:[0f,0f,0f,1f],scale:[0.01f,0.01f,0.01f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:marker ~ ~ ~ {Tags:["dke.eggm"]}
particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force
particle minecraft:end_rod ~ ~ ~ 0 0 0 0.7 120 force
particle minecraft:reverse_portal ~ ~ ~ 0.2 0.2 0.2 1.2 80 force
particle minecraft:glow ~ ~ ~ 0.5 0.5 0.5 0.3 40 force
execute as @a[predicate=dke:dragon_lair] at @s run playsound dke:soul.glow_soul master @s ~ ~ ~ 3 1 1
kill @s
