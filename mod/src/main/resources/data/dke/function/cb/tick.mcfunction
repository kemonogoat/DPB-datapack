# llamado cada tick desde p2/tick
scoreboard players remove @a[scores={dke.cbh=1..}] dke.cbh 1
execute as @e[type=minecraft:item_display,tag=dke.cb.ep] at @s run function dke:cb/ep_tick
execute as @e[type=minecraft:item_display,tag=dke.cb.mc] at @s run function dke:cb/mc_tick
execute as @e[type=minecraft:item_display,tag=dke.cb.bn] at @s run function dke:cb/bn_tick
execute as @e[type=minecraft:item_display,tag=dke.cb.mn] at @s run function dke:cb/mn_tick
execute as @e[type=minecraft:marker,tag=dke.cb.wv] at @s run function dke:cb/wv_tick
execute as @e[type=minecraft:marker,tag=dke.cb.sw] at @s run function dke:cb/sw_tick
execute as @e[type=minecraft:marker,tag=dke.cb.fr] at @s run function dke:cb/fr_tick
execute as @e[type=minecraft:marker,tag=dke.cb.sl] at @s run function dke:cb/sl_tick
execute if score $cmm dke.cb matches 1.. run function dke:cb/mus_tick
# Ultimate v220: entidades del ataque FIRE (varas, fireshots, magma)
execute if entity @e[tag=dke.cbf.e,limit=1] run function dke:cbf/ent
execute if score $st dke.cb matches 2 run function dke:cb/entry
execute if score $st dke.cb matches 3 run function dke:cb/run
execute if entity @e[type=minecraft:item_display,tag=dke.cb.wa,limit=1] run function dke:cb/wings_tick
execute if entity @e[type=minecraft:marker,tag=dke.cb.lk,limit=1] run function dke:cb/lk_tick
