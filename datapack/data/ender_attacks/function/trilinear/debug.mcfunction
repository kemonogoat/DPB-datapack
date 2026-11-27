# ender_attacks:trilinear/debug   (as jugador) /function ender_attacks:trilinear/debug  -> cuenta las entidades del ataque en el End (paredes w0..w3, techo c0, cremas, marcador). Cada superficie debe valer 1
execute in minecraft:the_end store result score #dm ender_tri if entity @e[type=minecraft:marker,tag=tl_core]
execute in minecraft:the_end store result score #db ender_tri if entity @e[type=minecraft:item_display,tag=tl_ball]
execute in minecraft:the_end store result score #dw0 ender_tri if entity @e[type=minecraft:item_display,tag=tl_w0]
execute in minecraft:the_end store result score #dw1 ender_tri if entity @e[type=minecraft:item_display,tag=tl_w1]
execute in minecraft:the_end store result score #dw2 ender_tri if entity @e[type=minecraft:item_display,tag=tl_w2]
execute in minecraft:the_end store result score #dw3 ender_tri if entity @e[type=minecraft:item_display,tag=tl_w3]
execute in minecraft:the_end store result score #dc0 ender_tri if entity @e[type=minecraft:item_display,tag=tl_c0]
tellraw @s [{"text":"[Trilinear debug] ","color":"light_purple"},{"text":"run=","color":"gray"},{"score":{"name":"#run","objective":"ender_tri"}},{"text":" t=","color":"gray"},{"score":{"name":"#t","objective":"ender_tri"}},{"text":" | marcador=","color":"gray"},{"score":{"name":"#dm","objective":"ender_tri"}},{"text":" cremas=","color":"gray"},{"score":{"name":"#db","objective":"ender_tri"}},{"text":" | paredes w0/w1/w2/w3=","color":"gray"},{"score":{"name":"#dw0","objective":"ender_tri"}},{"text":"/"},{"score":{"name":"#dw1","objective":"ender_tri"}},{"text":"/"},{"score":{"name":"#dw2","objective":"ender_tri"}},{"text":"/"},{"score":{"name":"#dw3","objective":"ender_tri"}},{"text":" techo=","color":"gray"},{"score":{"name":"#dc0","objective":"ender_tri"}}]
