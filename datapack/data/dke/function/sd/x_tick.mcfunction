# Ultimate v135: bloque despedido: vuela hacia fuera girando en espiral 14 ticks y estalla en particulas. Ejecutor: block_display dke.sd.x (compat/phase_tick). Forzar: /function dke:force/soul_drill
scoreboard players add @s dke.sdi 1
execute at @s run tp @s ^ ^ ^0.7 ~9 ~
particle minecraft:dust{color:[0.62,0.12,1.0],scale:1.5} ~ ~ ~ 0.1 0.1 0.1 0 1 force @a[distance=..96]
execute if score @s dke.sdi matches 14.. run particle minecraft:block{block_state:"minecraft:obsidian"} ~ ~ ~ 0.5 0.5 0.5 0 10 force @a[distance=..96]
execute if score @s dke.sdi matches 14.. run particle minecraft:reverse_portal ~ ~ ~ 0.3 0.3 0.3 0.2 8 force @a[distance=..96]
execute if score @s dke.sdi matches 14.. if predicate dke:chance40 run playsound minecraft:block.glass.break hostile @a[distance=..64] ~ ~ ~ 0.6 0.6
execute if score @s dke.sdi matches 14.. run kill @s
