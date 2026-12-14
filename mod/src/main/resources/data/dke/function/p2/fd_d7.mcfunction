# DPB mod 1.0.69: parte de FURIOUS DIVE (Prime)
# v329: FURIOUS DIVE, dive 8/9: 1 dive cada 2 s (antes 3 a la vez por ronda) con su ojo de ender de aviso
execute in minecraft:the_end run summon minecraft:ender_dragon -20.8 140 12.0 {Tags:["trueEnding_mirrordragon","dke.fd"],NoAI:0b,Silent:1b,Invulnerable:1b}
execute in minecraft:the_end positioned -20.8 0 12.0 positioned over motion_blocking run summon minecraft:item_display ~ ~1.2 ~ {Tags:["dke.fdeye"],item:{id:"minecraft:ender_eye",count:1},billboard:"center",brightness:{block:15,sky:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.6f,1.6f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute in minecraft:the_end as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.ender_dragon.flap hostile @s ~ ~ ~ 3 0.7
