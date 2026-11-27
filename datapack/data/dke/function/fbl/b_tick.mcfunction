# Ultimate v129: bloque de obsidiana: dura 7 s y vuelve a end stone de fuera adentro (anillo 3 -> 0 cada 4 ticks). Ejecutor: marcador dke.fbl.b (compat/phase_tick). Forzar: /function dke:force/furious_blast
scoreboard players add @s dke.fbl 1
execute if entity @s[tag=dke.fbl.r3] if score @s dke.fbl matches 141.. run return run function dke:fbl/rv
execute if entity @s[tag=dke.fbl.r2] if score @s dke.fbl matches 145.. run return run function dke:fbl/rv
execute if entity @s[tag=dke.fbl.r1] if score @s dke.fbl matches 149.. run return run function dke:fbl/rv
execute if score @s dke.fbl matches 153.. run return run function dke:fbl/rv
# Ultimate v131: mantiene encendido el magic fire de la grieta (si se apaga). Forzar: /function dke:force/furious_blast
execute if entity @s[tag=dke.fbl.f] if block ~ ~1 ~ minecraft:air run setblock ~ ~1 ~ illagerinvasion:magic_fire
execute if predicate dke:chance40 if predicate dke:chance40 run particle minecraft:dust{color:[0.55,0.1,0.9],scale:0.7} ~ ~0.55 ~ 0.3 0 0.3 0 1 force @a[distance=..96]
