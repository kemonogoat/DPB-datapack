# Ultimate v177: INVOCACION DE CRISTALES: macro i,x,y,z: el pilar ya tiene su cristal (torre activa): marcador dke.sma (ultima = dke.smlast) y la espiral del centro gana un brazo / ejecutor: servidor (mod: DPBHooks.spikeDone) / forzar: function dke:sm/on {i:0,x:64,y:90,z:0}
execute unless score $sm dke.sm matches 1 run function dke:sm/start
scoreboard players set $smi dke.sm 0
tag @e[type=minecraft:marker,tag=dke.smlast] remove dke.smlast
$execute in minecraft:the_end run summon minecraft:marker $(x).5 $(y) $(z).5 {Tags:["dke.sm","dke.sma","dke.smlast"]}
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=dke.smt]
scoreboard players add $sma dke.sm 1
execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.smc] at @s run particle minecraft:dust{color:[1.0,0.9,1.0],scale:1.5} ~ ~ ~ 2 0.3 2 0 40 force
