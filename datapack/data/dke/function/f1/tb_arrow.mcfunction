# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# ejecutor: arco, con la rotacion hacia el jugador. Flecha de Poder 5 (damage 2+0,5*5+0,5 = 5,0), velocidad 3
playsound minecraft:entity.arrow.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.0 1.0
particle minecraft:crit ~ ~ ~ 0.2 0.2 0.2 0.1 6 force @a[distance=..96]
execute positioned ^ ^ ^1.5 run summon minecraft:arrow ~ ~ ~ {Tags:["dke.f1n","dke.f1tbarr"],pickup:0b,damage:5.0d,life:1140s}
execute positioned 0.0 0.0 0.0 run summon minecraft:marker ^ ^ ^3 {Tags:["dke.f1tbv"]}
data modify entity @e[type=minecraft:arrow,tag=dke.f1n,limit=1] Motion set from entity @e[type=minecraft:marker,tag=dke.f1tbv,limit=1] Pos
tag @e[type=minecraft:arrow,tag=dke.f1n] remove dke.f1n
kill @e[type=minecraft:marker,tag=dke.f1tbv]
