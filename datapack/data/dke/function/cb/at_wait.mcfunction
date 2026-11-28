# espera a que termine la rafaga (cba=0); seguridad: 30 s
scoreboard players add $at dke.cb 1
execute if score $at dke.cb matches 600.. run scoreboard players set @e[type=minecraft:blaze,tag=dke.cb.boss] dke.cba 0
execute if entity @e[type=minecraft:blaze,tag=dke.cb.boss,scores={dke.cba=0},limit=1] run function dke:cb/at_end
