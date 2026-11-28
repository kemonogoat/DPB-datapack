# Ultimate v155: quita la bola de fuego del descanso (slime sin botin + display) / ejecutor: cualquiera / forzar: function dke:raid/fb_kill
execute as @e[type=minecraft:slime,tag=dke.rfb] run data merge entity @s {DeathLootTable:"minecraft:empty"}
kill @e[type=minecraft:slime,tag=dke.rfb]
kill @e[type=minecraft:item_display,tag=dke.rfbd]
