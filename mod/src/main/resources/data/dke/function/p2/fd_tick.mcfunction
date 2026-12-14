# DPB mod 1.0.69: parte de FURIOUS DIVE (Prime)
# v321: FURIOUS DIVE, cada tick mientras $fd>=1 (desde p2/sched). $fd = ticks desde el inicio; $fdb = ticks desde la explosion central (0 = aun no).
execute unless score $fd dke.sq matches 1.. run return 0
scoreboard players add $fd dke.sq 1
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4},limit=1] run return run function dke:p2/fd_end
execute if score $fd dke.sq matches 1100.. run return run function dke:p2/fd_end
# v323: el aviso es un ojo de ender (dke.fdeye) en el suelo bajo cada dive, sin particulas ni glow; se retira cuando el senuelo desaparece
execute as @e[type=minecraft:item_display,tag=dke.fdeye] at @s positioned ~-2 -64 ~-2 unless entity @e[type=minecraft:ender_dragon,tag=dke.fd,dx=4,dy=400,dz=4,limit=1] run kill @s
# 9 dives, uno cada 2 s (40 ticks): t=2,42,...,322
# Ultimate v122: efectos rojos. Forzar: /function dke:force/furious_dive
function dke:p2/fd_fx
execute if score $fd dke.sq matches 2 run function dke:p2/fd_d0
execute if score $fd dke.sq matches 42 run function dke:p2/fd_d1
execute if score $fd dke.sq matches 82 run function dke:p2/fd_d2
execute if score $fd dke.sq matches 122 run function dke:p2/fd_d3
execute if score $fd dke.sq matches 162 run function dke:p2/fd_d4
execute if score $fd dke.sq matches 202 run function dke:p2/fd_d5
execute if score $fd dke.sq matches 242 run function dke:p2/fd_d6
execute if score $fd dke.sq matches 282 run function dke:p2/fd_d7
execute if score $fd dke.sq matches 322 run function dke:p2/fd_d8
# los dives normales (no el central) se retiran cuando ya han impactado
execute as @e[type=minecraft:ender_dragon,tag=dke.fd,tag=!dke.fdc,scores={trueEnding_count=903..}] run kill @s
# rugido antes del dive central y dive central
execute if score $fd dke.sq matches 370 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p2/fd_roar
execute if score $fd dke.sq matches 390 in minecraft:the_end run summon minecraft:ender_dragon 0 140 0 {Tags:["trueEnding_mirrordragon","dke.fd","dke.fdc"],NoAI:0b,Silent:1b,Invulnerable:1b}
execute if score $fd dke.sq matches 390 in minecraft:the_end positioned 0 0 0 positioned over motion_blocking run summon minecraft:item_display ~ ~1.2 ~ {Tags:["dke.fdeye"],item:{id:"minecraft:ender_eye",count:1},billboard:"center",brightness:{block:15,sky:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.6f,1.6f,1.6f],right_rotation:[0f,0f,0f,1f]}}
# impacto del dive central -> explosion (una sola vez)
execute if score $fdb dke.sq matches 0 as @e[type=minecraft:ender_dragon,tag=dke.fdc,scores={trueEnding_count=900..},limit=1] at @s run function dke:p2/fd_boom
execute if score $fdb dke.sq matches 1.. run function dke:p2/fd_after
