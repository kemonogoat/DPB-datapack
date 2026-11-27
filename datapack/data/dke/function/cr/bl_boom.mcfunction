# t=107: explosion de creeper SIN cargar (R=2: alcance 4 bloques, ~29 en el centro) simulada por franjas, sin romper bloques ni dañar end crystals/dragon. Ejecutor: blaze.
particle minecraft:explosion_emitter ~ ~0.9 ~ 0 0 0 0 1 force
playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 3 1
execute positioned ~ ~0.9 ~ as @a[distance=..0.5,gamemode=!spectator] run damage @s 26 dke:blast_boom
execute positioned ~ ~0.9 ~ as @a[distance=0.501..1,gamemode=!spectator] run damage @s 21 dke:blast_boom
execute positioned ~ ~0.9 ~ as @a[distance=1.001..1.5,gamemode=!spectator] run damage @s 17 dke:blast_boom
execute positioned ~ ~0.9 ~ as @a[distance=1.501..2,gamemode=!spectator] run damage @s 13 dke:blast_boom
execute positioned ~ ~0.9 ~ as @a[distance=2.001..2.5,gamemode=!spectator] run damage @s 10 dke:blast_boom
execute positioned ~ ~0.9 ~ as @a[distance=2.501..3,gamemode=!spectator] run damage @s 7 dke:blast_boom
execute positioned ~ ~0.9 ~ as @a[distance=3.001..3.5,gamemode=!spectator] run damage @s 4 dke:blast_boom
execute positioned ~ ~0.9 ~ as @a[distance=3.501..4,gamemode=!spectator] run damage @s 2 dke:blast_boom
