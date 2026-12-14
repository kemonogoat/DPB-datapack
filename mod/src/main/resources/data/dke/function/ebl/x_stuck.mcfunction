# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v143: hacha clavada: humo y desaparece a los 30 ticks. Ejecutor: hacha dke.ebx con dke.ebx.st. Forzar: /function dke:ebl/x_land como el hacha
execute if score @s dke.ebx matches 230.. run dpbvfx shape smoke 0.6 0 3A3A3A 0,0,0,0.4,0.4,0.4,0.02,15
execute if score @s dke.ebx matches 230.. run kill @s
