# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ejecutor: jugador alcanzado por el tajo (una vez por tajo).
# Ultimate v143: si el jugador bloqueo este tajo con el QTE (dke.ebl.b1/b2/b3) no recibe dano. Ejecutor: entidad alcanzada. Forzar: /function dke:force/ender_blade
execute if score $t dke.ebl matches 60..69 if entity @s[tag=dke.ebl.b1] run return run tag @s add dke.eb.hit
execute if score $t dke.ebl matches 80..89 if entity @s[tag=dke.ebl.b2] run return run tag @s add dke.eb.hit
execute if score $t dke.ebl matches 100..109 if entity @s[tag=dke.ebl.b3] run return run tag @s add dke.eb.hit
tag @s add dke.eb.hit
execute if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run damage @s 15.0 minecraft:mob_attack by @n[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon]
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run damage @s 15.0 minecraft:mob_attack
dpbvfx shape spark 1.4 0 FFA96A 0,1,0
