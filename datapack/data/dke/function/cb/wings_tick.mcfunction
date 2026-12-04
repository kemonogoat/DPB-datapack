# alas (billboard: siempre miran al jugador): salen del mismo punto de la espalda, una hacia cada lado de la pantalla, y aletean (periodo 23 ticks = 2 aleteos, ~75% mas rapido que antes)
execute unless entity @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] run kill @e[type=minecraft:item_display,tag=dke.cb.wing]
execute unless entity @e[type=minecraft:blaze,tag=dke.cb.clone,limit=1] run kill @e[type=minecraft:item_display,tag=dke.cb.cwing]
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s positioned ^ ^2.1 ^-0.75 run tp @e[type=minecraft:item_display,tag=dke.cb.wing] ~ ~ ~
execute as @e[type=minecraft:blaze,tag=dke.cb.clone,limit=1] at @s positioned ^ ^2.1 ^-0.75 run tp @e[type=minecraft:item_display,tag=dke.cb.cwing] ~ ~ ~
scoreboard players add $wc dke.cb 1
execute if score $wc dke.cb matches 1 run data modify storage dke:cb wd.d set value 5
execute if score $wc dke.cb matches 1 run function dke:cb/wings_up with storage dke:cb wd
execute if score $wc dke.cb matches 6 run data modify storage dke:cb wd.d set value 6
execute if score $wc dke.cb matches 6 run function dke:cb/wings_down with storage dke:cb wd
execute if score $wc dke.cb matches 12 run function dke:cb/wings_up with storage dke:cb wd
execute if score $wc dke.cb matches 18 run function dke:cb/wings_down with storage dke:cb wd
execute if score $wc dke.cb matches 23.. run scoreboard players set $wc dke.cb 0
