# ATAQUE GOLDEN SPEAR (v188): 5 oleadas (cada 30 ticks) de lanzas doradas sobre cada jugador. Dura 160 ticks. Ejecutor: global.
execute if score $ga dke.sq matches 1.. run return 0
scoreboard players set $ga dke.sq 1
execute if predicate dke:chance40 run playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 1.4 1.4
