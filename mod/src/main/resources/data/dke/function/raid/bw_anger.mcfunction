# Ultimate v175: llamada al liberarlo y cada 50 s (dke.rfs a 0) / ejecutor: warden dke.rbw libre / forzar: execute as @e[tag=dke.rbw] run function dke:raid/bw_anger
scoreboard players set @s dke.rfs 0
# Ultimate v172: el warden de la raid se enfada al maximo con el jugador mas cercano (asi no se va bajo tierra ni se queda quieto) / ejecutor: warden dke.rbw libre / forzar: execute as @e[tag=dke.rbw] at @s run function dke:raid/bw_anger
# Ultimate v174: el warden de la raid nunca se mete bajo tierra para desaparecer: cada segundo se le renueva la espera de excavar (dig_cooldown) / ejecutor: warden dke.rbw libre / forzar: execute as @e[tag=dke.rbw] run function dke:raid/bw_anger
data modify entity @s Brain.memories."minecraft:dig_cooldown" set value {value:{},ttl:1200L}
execute unless entity @p[gamemode=!spectator,gamemode=!creative,distance=..160] run return 0
data modify storage dke:raid an set value {suspects:[{anger:150}]}
data modify storage dke:raid an.suspects[0].uuid set from entity @p[gamemode=!spectator,gamemode=!creative,distance=..160] UUID
data modify entity @s anger set from storage dke:raid an
