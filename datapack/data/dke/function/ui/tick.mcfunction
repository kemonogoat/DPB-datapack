# UGLY IMPACT: cada tick mientras $act dke.ui = 1 (llamado desde p2/tick). Cada repeticion dura 60 ticks: 1-49 espadas esperando con el area marcada, 50 choque instantaneo (explosion + estela + hitbox), 60 siguiente repeticion
scoreboard players add $t dke.ui 1
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.ui.mark] run return run function dke:ui/end
execute unless entity @a[predicate=dke:dragon_lair,gamemode=!spectator] run return run function dke:ui/end
execute unless entity @e[type=minecraft:marker,tag=dke.ui.c] run return run function dke:ui/end
scoreboard players operation $q dke.ui = $t dke.ui
scoreboard players operation $q dke.ui %= #4 dke.ui
execute if score $t dke.ui matches 1..50 if score $q dke.ui matches 1 as @e[type=minecraft:marker,tag=dke.ui.c] at @s run function dke:ui/ring
execute if score $t dke.ui matches 1..49 as @e[type=minecraft:item_display,tag=dke.ui.sw] at @s run particle minecraft:end_rod ~ ~ ~ 0.5 0.5 0.5 0.03 2 force
execute if score $t dke.ui matches 50 run function dke:ui/collide
execute if score $t dke.ui matches 50..53 as @e[type=minecraft:marker,tag=dke.ui.c] at @s rotated as @s run function dke:ui/trail
execute if score $t dke.ui matches 50..58 as @e[type=minecraft:marker,tag=dke.ui.c] at @s rotated as @s run function dke:ui/col_hit
execute if score $t dke.ui matches 60.. if score $n dke.ui matches ..2 run return run function dke:ui/rep
execute if score $t dke.ui matches 60.. run function dke:ui/end
