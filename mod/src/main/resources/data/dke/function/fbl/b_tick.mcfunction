# DPB mod 1.0.69: parte de FURIOUS BLAST (Prime)
# DPB mod 1.0.23: sin polvo morado (lo cubre el VFX de grietas). Ejecutor: marcador dke.fbl.b. Forzar: /dpb attack furious_blast
# Ultimate v129: bloque de obsidiana: dura 7 s y vuelve a end stone de fuera adentro (anillo 3 -> 0 cada 4 ticks). Ejecutor: marcador dke.fbl.b (compat/phase_tick). Forzar: /function dke:force/furious_blast
scoreboard players add @s dke.fbl 1
execute if entity @s[tag=dke.fbl.r3] if score @s dke.fbl matches 141.. run return run function dke:fbl/rv
execute if entity @s[tag=dke.fbl.r2] if score @s dke.fbl matches 145.. run return run function dke:fbl/rv
execute if entity @s[tag=dke.fbl.r1] if score @s dke.fbl matches 149.. run return run function dke:fbl/rv
execute if score @s dke.fbl matches 153.. run return run function dke:fbl/rv
# Ultimate v131: mantiene encendido el magic fire de la grieta (si se apaga). Forzar: /function dke:force/furious_blast
execute if entity @s[tag=dke.fbl.f] if block ~ ~1 ~ minecraft:air run setblock ~ ~1 ~ illagerinvasion:magic_fire
