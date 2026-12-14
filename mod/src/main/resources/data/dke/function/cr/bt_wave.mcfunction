# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v228: explosion de BLAST en el punto: efecto del mod + sonido + dano por franjas (sin romper bloques) / ejecutor: jugador (posicion = centro de la explosion) / forzar: /function dke:force/crystal_raid_mob_v {v:3} y recibir 5 impactos
# DPB mod 1.0.5: + explosion pixelada FIRE BLAST
function dke:dv/c {c:"blastwave ~ ~ ~ 2.6"}
function dke:dv/c {c:"phit ~ ~0.8 ~ 0 1.6"}
playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 4 1
execute as @a[distance=..0.5,gamemode=!spectator] run damage @s 40 dke:blast_boom
execute as @a[distance=0.501..1,gamemode=!spectator] run damage @s 35 dke:blast_boom
execute as @a[distance=1.001..1.5,gamemode=!spectator] run damage @s 31 dke:blast_boom
execute as @a[distance=1.501..2,gamemode=!spectator] run damage @s 26 dke:blast_boom
execute as @a[distance=2.001..3,gamemode=!spectator] run damage @s 20 dke:blast_boom
execute as @a[distance=3.001..4,gamemode=!spectator] run damage @s 13 dke:blast_boom
execute as @a[distance=4.001..5,gamemode=!spectator] run damage @s 8 dke:blast_boom
execute as @a[distance=5.001..6,gamemode=!spectator] run damage @s 3 dke:blast_boom
