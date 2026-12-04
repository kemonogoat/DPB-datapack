# ejecutor: carga de torre (item_display dke.cb.ep). Vuela 1,3 bloques/tick al centro (0,92,0); estela del color de su variante
# si Chimera ya existe (intro) la carga la persigue
execute if score $ph dke.cb matches 1 if entity @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] facing entity @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] feet run tp @s ~ ~ ~ ~ ~
tp @s ^ ^ ^1.3
execute if score @s dke.cbi matches 0 run particle minecraft:dust{color:[1.0,0.5,0.0],scale:1.6} ~ ~ ~ 0.15 0.15 0.15 0 4 force
execute if score @s dke.cbi matches 1 run particle minecraft:dust{color:[0.55,0.85,1.0],scale:1.6} ~ ~ ~ 0.15 0.15 0.15 0 4 force
execute if score @s dke.cbi matches 2 run particle minecraft:dust{color:[1.0,0.8,0.1],scale:1.6} ~ ~ ~ 0.15 0.15 0.15 0 4 force
execute if score @s dke.cbi matches 3 run particle minecraft:dust{color:[0.1,0.8,0.7],scale:1.6} ~ ~ ~ 0.15 0.15 0.15 0 4 force
execute if score @s dke.cbi matches 4 run particle minecraft:dust{color:[1.0,1.0,1.0],scale:1.6} ~ ~ ~ 0.15 0.15 0.15 0 4 force
execute if score @s dke.cbi matches 5 run particle minecraft:dust{color:[0.35,0.35,0.35],scale:1.6} ~ ~ ~ 0.15 0.15 0.15 0 4 force
execute if score @s dke.cbi matches 6 run particle minecraft:dust{color:[0.9,0.05,0.05],scale:1.6} ~ ~ ~ 0.15 0.15 0.15 0 4 force
execute if score @s dke.cbi matches 7 run particle minecraft:dust{color:[0.1,0.1,0.15],scale:1.6} ~ ~ ~ 0.15 0.15 0.15 0 4 force
execute if score @s dke.cbi matches 8 run particle minecraft:dust{color:[0.4,0.9,0.7],scale:1.6} ~ ~ ~ 0.15 0.15 0.15 0 4 force
execute if score @s dke.cbi matches 9 run particle minecraft:dust{color:[0.4,0.9,0.7],scale:1.6} ~ ~ ~ 0.15 0.15 0.15 0 4 force
execute if score @s dke.cbi matches 8..9 run particle minecraft:portal ~ ~ ~ 0.2 0.2 0.2 0.3 6 force
execute if score @s dke.cbi matches 0 run particle minecraft:flame ~ ~ ~ 0.1 0.1 0.1 0.02 2 force
execute positioned 0 92 0 if entity @s[distance=..3] run function dke:cb/ep_arrive
execute if score $ph dke.cb matches 1 if entity @e[type=minecraft:blaze,tag=dke.cb.boss,distance=..3,limit=1] run function dke:cb/ep_arrive
