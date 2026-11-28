# Ultimate v143: hacha clavada: humo y desaparece a los 30 ticks. Ejecutor: hacha dke.ebx con dke.ebx.st. Forzar: /function dke:ebl/x_land como el hacha
execute if score @s dke.ebx matches 230.. run particle minecraft:smoke ~ ~ ~ 0.4 0.4 0.4 0.02 15 force @a[distance=..64]
execute if score @s dke.ebx matches 230.. run kill @s
