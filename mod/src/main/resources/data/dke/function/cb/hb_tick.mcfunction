# ejecutor: blaze 11 (dke.crv=11), en su posicion. Vida falsa 1000: cada golpe de jugador (cr/imm deja pasar solo los suyos) cuenta 1; 20 golpes = muerto. 700 ticks (35 s) activo, explosion de creeper sin cargar cada 140 ticks
execute if score @s dke.crw matches 0 run function dke:cb/hb_init
scoreboard players operation $x dke.cb = @s dke.crw
scoreboard players operation $x dke.cb /= $c3 dke.cb
scoreboard players operation $x dke.cb %= $c7 dke.cb
execute if score $x dke.cb matches 0 run team join dke_cb_0 @s
execute if score $x dke.cb matches 1 run team join dke_cb_1 @s
execute if score $x dke.cb matches 2 run team join dke_cb_2 @s
execute if score $x dke.cb matches 3 run team join dke_cb_3 @s
execute if score $x dke.cb matches 4 run team join dke_cb_4 @s
execute if score $x dke.cb matches 5 run team join dke_cb_5 @s
execute if score $x dke.cb matches 6 run team join dke_cb_6 @s
execute if score @s dke.crw matches 20 run title @a[predicate=dke:dragon_lair] actionbar {"text":"WARNING","color":"red","bold":true}
execute if score @s dke.crw matches 40 run title @a[predicate=dke:dragon_lair] actionbar {"text":"WARNING","color":"dark_red","bold":true}
execute if score @s dke.crw matches 60 run title @a[predicate=dke:dragon_lair] actionbar {"text":"WARNING","color":"red","bold":true}
particle minecraft:flame ~ ~0.9 ~ 0.4 0.5 0.4 0.02 2 force
execute if score @s dke.crw matches 140 run function dke:cr/bl_boom
execute if score @s dke.crw matches 280 run function dke:cr/bl_boom
execute if score @s dke.crw matches 420 run function dke:cr/bl_boom
execute if score @s dke.crw matches 560 run function dke:cr/bl_boom
execute store result score @s dke.crh run data get entity @s Health 1
execute if score @s dke.crh matches ..999 run function dke:cb/hb_hit
scoreboard players add @s dke.crw 1
execute if score @s dke.crw matches 700.. run function dke:cb/hb_expire
