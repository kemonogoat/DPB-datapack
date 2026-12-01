# Ultimate v177: INVOCACION DE CRISTALES (mod BEI DPB, en cada pilar): macro i,n,x,y,z: el centro dispara una perla hacia el cristal que va a aparecer y la ultima torre activa traza una linea hasta el / ejecutor: servidor (mod: DPBHooks.spikeStart) / forzar: function dke:sm/next {i:0,n:4,x:64,y:90,z:0}
execute unless score $sm dke.sm matches 1 run function dke:sm/start
scoreboard players set $smi dke.sm 0
scoreboard players set $smt dke.sm 0
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=dke.smt]
$execute in minecraft:the_end run summon minecraft:marker $(x).5 $(y) $(z).5 {Tags:["dke.sm","dke.smt"]}
execute in minecraft:the_end positioned 0.5 0 0.5 positioned over motion_blocking_no_leaves positioned ~ ~3 ~ run function dke:sm/pearl
