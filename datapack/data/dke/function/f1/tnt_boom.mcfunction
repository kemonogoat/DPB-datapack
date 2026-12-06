# Ultimate v209 (dano por jugador con execute as, antes no cargaba): explosion falsa de la TNT (sin romper bloques): particulas, sonido y dano segun distancia (14 a <=2, 9 a <=4, 4 a <=6) / ejecutor: TNT (en su posicion) / forzar: /function dke:force/cp/all_a
particle minecraft:explosion_emitter ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..96]
particle minecraft:flame ~ ~0.5 ~ 1.2 0.8 1.2 0.12 40 force @a[distance=..96]
particle minecraft:large_smoke ~ ~0.5 ~ 1 0.8 1 0.05 25 force @a[distance=..96]
playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 4 0.9
execute as @a[gamemode=!spectator,gamemode=!creative,distance=..2] run damage @s 14 minecraft:explosion
execute as @a[gamemode=!spectator,gamemode=!creative,distance=2.001..4] run damage @s 9 minecraft:explosion
execute as @a[gamemode=!spectator,gamemode=!creative,distance=4.001..6] run damage @s 4 minecraft:explosion
kill @s
