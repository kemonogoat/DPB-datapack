# ender_attacks:trilinear/stop   Cancela el ataque (el cubo desaparece y el transito vuelve a ser libre)
scoreboard players set #run ender_tri 0
schedule clear ender_attacks:trilinear/loop
stopsound @a master minecraft:block.conduit.ambient
stopsound @a master minecraft:block.respawn_anchor.ambient
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=tl_core]
execute in minecraft:the_end run kill @e[type=minecraft:item_display,tag=tl_ball]
execute in minecraft:the_end run kill @e[type=minecraft:item_display,tag=tl_surf]
