# DPB mod 1.0.69: parte de GRAVITY-SHOCK (Prime)
# v102 (ojos de ender, unico ataque de torre): un OJO DE ENDER (el de las torres de la fase 1: teledirigido, 10 de dano magico) de una torre al azar contra un jugador al azar en el aire. Cada 30 ticks (el mismo ritmo medio que antes).
tag @a remove dke.gs.t
tag @a[tag=dke.gs.up,gamemode=!spectator,predicate=dke:dragon_lair,nbt={OnGround:0b},sort=random,limit=1] add dke.gs.t
execute unless entity @a[tag=dke.gs.t,limit=1] run return 0
# Ultimate v113: dispara el cristal que se cargo (dke.gs.ec); si no hay, uno al azar. Ejecutor: global. Forzar: /function dke:force/gravity_shock
execute as @e[type=minecraft:end_crystal,tag=dke.gs.ec,limit=1] at @s run function dke:gsh/shoot_ec
execute unless entity @e[type=minecraft:end_crystal,tag=dke.gs.ec,limit=1] as @e[type=minecraft:end_crystal,predicate=dke:dragon_lair,sort=random,limit=1] at @s run function dke:gsh/shoot_ec
tag @a remove dke.gs.t
