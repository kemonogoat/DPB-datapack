# DPB mod 1.0.9 (antes v188, t268): climax de las alas en el pico de la musica: onda, destello y motas magenta, cian y amarillas; el sonido va en si/snd / ejecutor: servidor (si/run, t276) / forzar: function dke:force/summon_intro
execute as @e[type=minecraft:block_display,tag=dke.si.e] at @s run particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force
execute as @e[type=minecraft:block_display,tag=dke.si.e] at @s run particle minecraft:dust{color:[1.0,0.3,0.95],scale:2.0} ~ ~ ~ 9 3 9 0 90 force
execute as @e[type=minecraft:block_display,tag=dke.si.e] at @s run particle minecraft:dust{color:[0.36,0.94,0.92],scale:2.0} ~ ~ ~ 9 4 9 0 50 force
execute as @e[type=minecraft:block_display,tag=dke.si.e] at @s run particle minecraft:dust{color:[1.0,0.93,0.44],scale:2.0} ~ ~ ~ 9 4 9 0 50 force
execute as @e[type=minecraft:block_display,tag=dke.si.e] at @s run particle minecraft:sonic_boom ~ ~ ~ 0 0 0 0 1 force
