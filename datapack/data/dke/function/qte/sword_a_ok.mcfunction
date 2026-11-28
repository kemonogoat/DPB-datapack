# Ultimate v140: parte A superada: pausa de 6 ticks con aviso (sonido + la espada brilla) y luego la tecla al azar. Ejecutor: jugador (lo llama el mod). Forzar: /function dke:qte/sword_a_ok
scoreboard players set @s dke.qss 1
scoreboard players set @s dke.qst 6
scoreboard players set @s dke.qscd 100
playsound minecraft:block.note_block.pling player @s ~ ~ ~ 1 2
playsound minecraft:block.amethyst_block.resonate player @s ~ ~ ~ 1 1.4
execute as @e[type=minecraft:item_display,tag=dke.qs.l,limit=1] at @s run function dke:qte/sword_glow
