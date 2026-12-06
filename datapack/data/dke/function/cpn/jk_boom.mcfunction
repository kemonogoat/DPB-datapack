# Ultimate v209 (dano por jugador con execute as, antes no cargaba): a25: explosion falsa del creeper cargado (30 a <=3, 18 a <=5.5, 8 a <=8 bloques) y se borran creeper y zombie / ejecutor: creeper dke.cpnjc / forzar: /function dke:force/cp/a25
particle minecraft:explosion_emitter ~ ~0.5 ~ 1 0.5 1 0 3 force @a[distance=..128]
particle minecraft:flame ~ ~0.5 ~ 2 1 2 0.2 80 force @a[distance=..128]
particle minecraft:electric_spark ~ ~1 ~ 2 1.5 2 0.3 50 force @a[distance=..128]
playsound minecraft:entity.generic.explode hostile @a[distance=..96] ~ ~ ~ 6 0.6
playsound minecraft:entity.lightning_bolt.thunder hostile @a[distance=..96] ~ ~ ~ 2 1.4
execute as @a[gamemode=!spectator,gamemode=!creative,distance=..3] run damage @s 30 minecraft:explosion
execute as @a[gamemode=!spectator,gamemode=!creative,distance=3.001..5.5] run damage @s 18 minecraft:explosion
execute as @a[gamemode=!spectator,gamemode=!creative,distance=5.501..8] run damage @s 8 minecraft:explosion
kill @e[type=minecraft:zombie,tag=dke.cpnjz]
kill @s
