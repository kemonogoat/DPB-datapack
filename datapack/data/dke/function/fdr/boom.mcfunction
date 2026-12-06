# Ultimate v209 (dano por jugador con execute as, antes no cargaba): explosion falsa de creeper cargado en el taladro (30 de dano a <=3, 18 a <=5.5, 8 a <=8 bloques), sin romper bloques / ejecutor: marcador dke.sd.g (suelo del taladro) / forzar: /function dke:force/furious_drill
particle minecraft:explosion_emitter ~ ~1 ~ 1.5 0.5 1.5 0 4 force @a[distance=..128]
particle minecraft:electric_spark ~ ~1.5 ~ 2.5 1.5 2.5 0.4 80 force @a[distance=..128]
particle minecraft:dust{color:[0.6,0.1,0.9],scale:2.5} ~ ~1 ~ 3 1 3 0 80 force @a[distance=..128]
particle minecraft:block{block_state:"minecraft:obsidian"} ~ ~0.5 ~ 2 0.5 2 0.4 100 force @a[distance=..128]
playsound minecraft:entity.creeper.primed hostile @a[distance=..96] ~ ~ ~ 3 0.5
playsound minecraft:entity.generic.explode hostile @a[distance=..96] ~ ~ ~ 6 0.6
playsound minecraft:entity.lightning_bolt.thunder hostile @a[distance=..96] ~ ~ ~ 2 1.4
execute as @a[gamemode=!spectator,gamemode=!creative,distance=..3] run damage @s 30 minecraft:explosion
execute as @a[gamemode=!spectator,gamemode=!creative,distance=3.001..5.5] run damage @s 18 minecraft:explosion
execute as @a[gamemode=!spectator,gamemode=!creative,distance=5.501..8] run damage @s 8 minecraft:explosion
