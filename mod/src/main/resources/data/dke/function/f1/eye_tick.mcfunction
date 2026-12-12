# Ultimate v99: particulas forzadas solo a jugadores a <=96 bloques (rendimiento). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# v333: ojo de ender recto del dragon de Chaos Prison (ejecutor: el ojo). 1 bloque/tick (antes 2: -50 %), ATRAVIESA los bloques y solo explota si toca a un jugador. Vive 80 ticks (mismo alcance de 80 bloques). NO es teledirigido.
scoreboard players add @s dke.cooldown 1
execute if predicate dke:chance/50 run particle glow ~ ~ ~ 0.2 0.2 0.2 0 1 force @a[distance=..96]
particle portal ~ ~ ~ 0.1 0.1 0.1 0.01 1 force @a[distance=..96]
tp @s ^ ^ ^1
execute if entity @a[distance=..3,gamemode=!spectator,gamemode=!creative,limit=1] run return run function dke:f1/eye_hit
execute if score @s dke.cooldown matches 80.. run kill @s
