# espera a que termine la rafaga (cba=0); seguridad: 30 s
scoreboard players add $at dke.cb 1
# Ultimate v220: FIRE dura mas de 30 s: sin seguridad mientras dure (cbf/finish pone cba 0)
execute if score $ph dke.cbf matches 1.. run scoreboard players set $at dke.cb 0
execute if score $at dke.cb matches 600.. run scoreboard players set @e[type=minecraft:blaze,tag=dke.cb.boss] dke.cba 0
execute if entity @e[type=minecraft:blaze,tag=dke.cb.boss,scores={dke.cba=0},limit=1] run function dke:cb/at_end
