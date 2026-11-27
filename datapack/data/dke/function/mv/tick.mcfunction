# v353: MOVILIDAD VERTICAL del dragon de Prime. Cada 8-15 s (cuando no esta en ningun ataque) hace un DASH: sube rapido y (A, 50 %) pica hacia abajo o (B, 50 %) se lanza contra un jugador y arrasa a ras de suelo empujandolo y haciendo gran dano por contacto, y vuelve a subir. Global, cada tick (desde p2/tick). Estado: $mvs 0 idle | 1 subida | 2 picada | 3 arrastre (B) | 4 salida
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4,dke.seq=0}] run return run function dke:mv/stop
execute if score $mvs dke.mv matches 0 run function dke:mv/idle
execute if score $mvs dke.mv matches 1.. as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4,dke.seq=0}] at @s run function dke:mv/run
