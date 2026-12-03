# Ultimate v188 (huevo = block_display): impacto al estirar las alas: onda, destello y aleteo / ejecutor: servidor (si/run, t 278) / forzar: automatico
execute as @e[type=minecraft:block_display,tag=dke.si.e] at @s run particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force
execute as @e[type=minecraft:block_display,tag=dke.si.e] at @s run particle minecraft:dust{color:[1.0,0.3,0.95],scale:2.0} ~ ~ ~ 9 3 9 0 160 force
execute as @e[type=minecraft:block_display,tag=dke.si.e] at @s run particle minecraft:sonic_boom ~ ~ ~ 0 0 0 0 1 force
execute as @e[type=minecraft:block_display,tag=dke.si.e] at @s run playsound minecraft:entity.ender_dragon.flap hostile @a ~ ~ ~ 6 0.5
