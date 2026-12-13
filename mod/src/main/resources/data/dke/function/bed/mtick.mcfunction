# ejecutor: marcador del martillo, en el punto de la muerte. 0-29: martillo de ENDER BLADE levantado (axe_a); 30: golpe (explosion + se destruyen objetos y XP); despues martillo clavado hasta el tick 100.
scoreboard players add @s dke.bed 1
execute if score @s dke.bed matches 1 run function dke:ebl/axe_a
execute if score @s dke.bed matches 1 run tag @e[type=minecraft:item_display,tag=dke.ebl.axa,distance=..14] add dke.ebl.bed
execute if score @s dke.bed matches 30 run function dke:ebl/axe_hit
execute if score @s dke.bed matches 30 run tag @e[type=minecraft:item_display,tag=dke.ebl.axs,distance=..14] add dke.ebl.bed
execute if score @s dke.bed matches 30 run kill @e[type=minecraft:item,distance=..12]
execute if score @s dke.bed matches 30 run kill @e[type=minecraft:experience_orb,distance=..12]
execute if score @s dke.bed matches 31..100 run kill @e[type=minecraft:item,distance=..12]
execute if score @s dke.bed matches 101.. run kill @e[type=minecraft:item_display,tag=dke.ebl.bed,distance=..14]
execute if score @s dke.bed matches 101.. run kill @s
