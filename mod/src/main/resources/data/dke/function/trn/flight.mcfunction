# DPB mod 1.0.69: parte de BLACK HOLE (Prime)
# v276: wind charge del dragon en vuelo ($twc=1). Se sigue su posicion con un marcador; cuando desaparece (impacto en suelo/bloque/jugador) o pasan 6 s, nace el tornado en el ultimo punto conocido
scoreboard players add $twt dke.sq 1
execute if entity @e[type=minecraft:wind_charge,tag=dke.trn.wc,limit=1] run tp @e[type=minecraft:marker,tag=dke.trn.wm,limit=1] @e[type=minecraft:wind_charge,tag=dke.trn.wc,limit=1]
execute if entity @e[type=minecraft:wind_charge,tag=dke.trn.wc,limit=1] unless score $twt dke.sq matches 120.. run return 0
kill @e[type=minecraft:wind_charge,tag=dke.trn.wc]
scoreboard players set $twc dke.sq 0
execute at @e[type=minecraft:marker,tag=dke.trn.wm,limit=1] positioned over motion_blocking run function tornado:start
kill @e[type=minecraft:marker,tag=dke.trn.wm]
