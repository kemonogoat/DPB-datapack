# Ultimate v198: a21: dispara la flecha (nace a 8 bloques del dragon, velocidad 3, dano 5.0 = Poder 5) / ejecutor: dragon, rotacion = direccion / forzar: /function dke:force/cp/a21
playsound minecraft:entity.arrow.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 0.8
execute positioned ^ ^ ^8 run particle minecraft:crit ~ ~ ~ 0.2 0.2 0.2 0.1 4 force @a[distance=..96]
execute positioned ^ ^ ^8 run summon minecraft:arrow ~ ~ ~ {Tags:["dke.f1n","dke.f1ar"],pickup:0b,damage:5.0d,crit:1b,life:1100s,Glowing:1b}
execute positioned 0.0 0.0 0.0 run summon minecraft:marker ^ ^ ^3 {Tags:["dke.cpnv"]}
data modify entity @e[type=minecraft:arrow,tag=dke.f1n,limit=1] Motion set from entity @e[type=minecraft:marker,tag=dke.cpnv,limit=1] Pos
tag @e[type=minecraft:arrow,tag=dke.f1n] remove dke.f1n
kill @e[type=minecraft:marker,tag=dke.cpnv]
# DPB mod 1.0.2g: contorno morado en la lluvia de flechas
team join dke_arw @e[type=minecraft:arrow,tag=dke.f1ar,team=]
