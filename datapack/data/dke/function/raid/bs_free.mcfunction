# Ultimate v172: se libera el warden/wither quieto (murio el resto de la oleada): IA y dano; warden con lentitud II (y enfadado con el jugador mas cercano, bw_anger), wither con velocidad I / ejecutor: servidor (raid/run) / forzar: function dke:raid/bs_free
execute as @e[tag=dke.rbf] run data merge entity @s {NoAI:0b,Invulnerable:0b}
effect give @e[type=minecraft:warden,tag=dke.rbf] minecraft:slowness infinite 1 true
effect give @e[type=minecraft:wither,tag=dke.rbf] minecraft:speed infinite 0 true
execute as @e[type=minecraft:warden,tag=dke.rbf] at @s run function dke:raid/bw_anger
execute as @e[type=minecraft:warden,tag=dke.rbf] at @s run playsound minecraft:entity.warden.roar hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 8 0.9 0.5
execute as @e[type=minecraft:warden,tag=dke.rbf] at @s run particle minecraft:sculk_soul ~ ~1.5 ~ 0.8 1 0.8 0.1 60 force @a[distance=..200]
execute as @e[type=minecraft:wither,tag=dke.rbf] at @s run playsound minecraft:entity.wither.spawn hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 8 1 0.5
execute as @e[type=minecraft:wither,tag=dke.rbf] at @s run particle minecraft:explosion_emitter ~ ~1.5 ~ 0 0 0 0 1 force @a[distance=..200]
execute as @e[tag=dke.rbf] at @s run particle minecraft:flash ~ ~1.5 ~ 0 0 0 0 1 force @a[distance=..200]
tag @e[tag=dke.rbf] remove dke.rbf
