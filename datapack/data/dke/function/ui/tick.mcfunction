# Ultimate v126: espadas que llegan girando desde lejos (ui/sw_tick), aviso de runas con parpadeo blanco en t=40..50, sonido de carga en t=40. Ejecutor: global (p2/tick). Forzar: /function dke:force/ugly_impact
# UGLY IMPACT: cada tick mientras $act dke.ui = 1 (llamado desde p2/tick). Cada repeticion dura 60 ticks: 1-49 espadas esperando con el area marcada, 50 choque instantaneo (explosion + estela + hitbox), 60 siguiente repeticion
scoreboard players add $t dke.ui 1
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.ui.mark,limit=1] run return run function dke:ui/end
execute unless entity @a[predicate=dke:dragon_lair,gamemode=!spectator,limit=1] run return run function dke:ui/end
execute unless entity @e[type=minecraft:marker,tag=dke.ui.c,limit=1] run return run function dke:ui/end
scoreboard players operation $q dke.ui = $t dke.ui
scoreboard players operation $q dke.ui %= #4 dke.ui
execute if score $t dke.ui matches 1..50 if score $q dke.ui matches 1 as @e[type=minecraft:marker,tag=dke.ui.c] at @s run function dke:ui/ring
scoreboard players operation $q2 dke.ui = $t dke.ui
scoreboard players operation $q2 dke.ui %= #2 dke.ui
scoreboard players operation $q6 dke.ui = $t dke.ui
scoreboard players operation $q6 dke.ui %= #6 dke.ui
scoreboard players operation $k dke.ui = $t dke.ui
scoreboard players operation $k dke.ui /= #2 dke.ui
scoreboard players operation $k dke.ui %= #4 dke.ui
execute if score $t dke.ui matches 1..50 as @e[type=minecraft:item_display,tag=dke.ui.sw] at @s run function dke:ui/sw_tick
execute if score $t dke.ui matches 40 as @e[type=minecraft:marker,tag=dke.ui.c] at @s run playsound minecraft:block.respawn_anchor.charge hostile @a[distance=..64] ~ ~ ~ 2 1.4
# Ultimate v120: anillo que se cierra y estela de las espadas. Forzar: /function dke:force/ugly_impact
execute if score $t dke.ui matches 1..49 if score $q dke.ui matches 0 as @e[type=minecraft:marker,tag=dke.ui.c] at @s run function dke:ui/close
execute if score $t dke.ui matches 1..49 if score $q dke.ui matches 2 as @e[type=minecraft:marker,tag=dke.ui.c] at @s run function dke:ui/close
execute if score $t dke.ui matches 50 run function dke:ui/collide
execute if score $t dke.ui matches 50..58 as @e[type=minecraft:marker,tag=dke.ui.c] at @s rotated as @s run function dke:ui/col_hit
execute if score $t dke.ui matches 60.. if score $n dke.ui matches ..2 run return run function dke:ui/rep
execute if score $t dke.ui matches 60.. run function dke:ui/end
