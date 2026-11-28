# Ultimate v155: un jugador acerto a la bola de fuego con un proyectil: explota y la siguiente oleada empieza ya ($rt 1 -> raid/next en el tick siguiente) / ejecutor: el jugador (advancement dke:raid_fb_hit) / forzar: execute as @p run function dke:raid/fb_hit
advancement revoke @s only dke:raid_fb_hit
execute unless score $rt dke.raid matches -2 run return 0
execute as @e[type=minecraft:item_display,tag=dke.rfbd] at @s run particle minecraft:explosion_emitter ~ ~ ~ 0 0 0 0 1 force @a[distance=..160]
execute as @e[type=minecraft:item_display,tag=dke.rfbd] at @s run particle minecraft:flame ~ ~ ~ 0.3 0.3 0.3 0.35 80 force @a[distance=..160]
execute as @e[type=minecraft:item_display,tag=dke.rfbd] at @s run playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 0.8 0.3
execute as @e[type=minecraft:item_display,tag=dke.rfbd] at @s run playsound minecraft:entity.ghast.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 0.6 0.3
function dke:raid/fb_kill
scoreboard players set $rt dke.raid 1
