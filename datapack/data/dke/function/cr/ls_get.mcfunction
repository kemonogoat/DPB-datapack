# el blaze recibe 10 hp: suena la bruja bebiendo pociones
scoreboard players add @s dke.lsh 10
playsound minecraft:entity.witch.drink hostile @a[distance=..80] ~ ~ ~ 2 1
particle minecraft:dust{color:[0.95,0.05,0.05],scale:1.6} ~ ~1 ~ 0.5 0.6 0.5 0 14 force
particle minecraft:heart ~ ~1.8 ~ 0.3 0.2 0.3 0 2 force
