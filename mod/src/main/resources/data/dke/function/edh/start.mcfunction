# DPB mod 1.0.69: ATAQUE EYE DASH | Prime (fase 3) | id 35
# DPB mod 1.0.69: ATAQUE que hace: ojo de ender con rueda de engranaje que carga y recorre el suelo, explota y se parte / ejecutor: dragon / forzar: /dpb attack eye_dash
# Ultimate v216: EYE DASH normal: $fur dke.edh 0 (FURIOUS EYE DASH lo pone a 1 en edh/fstart) / ejecutor: dragon / forzar: /function dke:force/furious_eye_dash
# Ultimate v212: apunta tambien a jugadores en creativo (el dano sigue sin afectarles) / ejecutor: igual que abajo / forzar: /function dke:force/eye_dash
# Ultimate v211: EYE DASH (Prime, id 35): el dragon suelta un ojo de ender plano que cae con gravedad y rebota; el dragon queda ocupado 30 ticks ($eha) / ejecutor: dragon / forzar: /function dke:force/eye_dash
function dke:edh/clean
function dke:edh/k
scoreboard players set $fur dke.edh 0
scoreboard players set $on dke.edh 1
scoreboard players set $eha dke.edh 30
# DPB mod 1.0.20: el ojo es un item_display vacio: lo dibuja el mod (dpbvfx spin ... eye) / ejecutor: dragon / forzar: /function dke:force/eye_dash
summon minecraft:item_display ~ ~-1 ~ {Tags:["dke.edh.e"],teleport_duration:1,view_range:8f,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.6f,1.6f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=dke.edh.e,limit=1] at @s positioned over motion_blocking_no_leaves if block ~ ~-1 ~ #minecraft:air at @p[gamemode=!spectator] rotated ~ 0 run tp @e[type=minecraft:item_display,tag=dke.edh.e,limit=1] ^ ^14 ^8
execute as @e[type=minecraft:item_display,tag=dke.edh.e,limit=1] at @s run function dke:edh/e_init
dpbvfx spin @e[type=minecraft:item_display,tag=dke.edh.e] eye 1.4 2ce0a8 14
playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.8
playsound minecraft:entity.ender_eye.launch hostile @a[distance=..96] ~ ~ ~ 3 0.6
