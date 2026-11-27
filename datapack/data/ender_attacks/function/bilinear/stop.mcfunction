# ender_attacks:bilinear/stop   Cancela el ataque (los planos desaparecen y el transito vuelve a ser libre)
scoreboard players set #run ender_bil 0
schedule clear ender_attacks:bilinear/loop
stopsound @a master minecraft:block.conduit.ambient
stopsound @a master minecraft:block.respawn_anchor.ambient
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=bl_core]
execute in minecraft:the_end run kill @e[type=minecraft:item_display,tag=bl_ball]
