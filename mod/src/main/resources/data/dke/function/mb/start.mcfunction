# DPB mod 1.0.69: ATAQUE METEOR BURST | Prime (fase 3) | id 28
# DPB mod 1.0.69: ATAQUE que hace: 6 cargas de fuego magico orbitan al dragon 2 s y luego salen hacia los jugadores / ejecutor: dragon / forzar: /dpb attack meteor_burst
# Ultimate v90: ahora son item_display (magical fire charge de Illager Invasion). Ejecutor: igual que abajo. Forzar: /function dke:force/meteor_burst
# Ultimate v89 METEOR BURST (Prime, antes a23 de Chaos Prison): 6 magical fire charges orbitan al dragon 2 s y despues los lanza uno a uno (cada 0,5 s) contra jugadores al azar; explotan al impactar (radio 3,5): golpe 7. Ejecutor: dragon (lo llama p2/sq_pick, id 28). Forzar: /function dke:force/meteor_burst
execute if score $mba dke.mb matches 1.. run return 0
execute unless entity @a[predicate=dke:dragon_lair,gamemode=!spectator,limit=1] run return 0
tag @s add trueEnding_inattack
tag @s add dke.mb.mark
scoreboard players set $mba dke.mb 1
scoreboard players set $mbt dke.mb 0
