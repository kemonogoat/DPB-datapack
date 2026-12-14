# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.34: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.33: colores complementarios (morado -> 2EFF9B, blanco -> FF2E92; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.20: particulas de obsidiana cambiadas por polvo morado (la rueda ya no es de bloques) / ejecutor: igual que abajo / forzar: /function dke:force/eye_dash
# DPB mod 1.0.16: al empezar a cargar, la rueda reune energia del mod (chispas que caen en espiral, cada vez mas) hasta que sale / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
# Ultimate v215: sin la ruta de particulas en el suelo (borrados rt_go/rt_step); sigue la marca roja sobre el jugador los 2 primeros segundos / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
# Ultimate v213: efectos de carga estilo spin dash (edh/c_fx: brillo multicolor, particulas hacia la rueda, polvo detras) / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
# Ultimate v212: apunta tambien a jugadores en creativo (el dano sigue sin afectarles) / ejecutor: igual que abajo / forzar: /function dke:force/eye_dash
# Ultimate v211: EYE DASH: carga (96 ticks, lo que dura el sonido): gira cada vez mas rapido; los 2 primeros segundos mira al jugador mas cercano, lo marca y dibuja la ruta en rojo; despues la ruta queda fija (morada) y espera; al acabar sale (spindash shot, estado 4) / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
scoreboard players operation $v dke.edh = @s dke.edht
scoreboard players operation $v dke.edh /= #12 dke.edh
dpbvfx puff glow ~ ~-1 ~ 0.6 0.3 0.6 0.1 2 1.4 [0.18,1.0,0.608]
execute if score @s dke.edht matches ..40 facing entity @p[gamemode=!spectator] feet run tp @s ~ ~ ~ ~ 0
execute if score @s dke.edht matches ..40 at @p[gamemode=!spectator] run dpbvfx puff glow ~ ~2.5 ~ 0.3 0.05 0.3 0 3 1.5 [1.0,0.1,0.1]
scoreboard players operation $m dke.edh = @s dke.edht
scoreboard players operation $m dke.edh %= #3 dke.edh
execute if score @s dke.edht matches 40 run playsound minecraft:block.respawn_anchor.set_spawn hostile @a[distance=..64] ~ ~ ~ 1.5 1.6
execute if score @s dke.edht matches 1 if score @s dke.edhl matches 1 run dpbvfx fx charge ~ ~ ~ ~ ~ ~ 2eff9b 2.6 96
execute if score @s dke.edht matches 1 if score @s dke.edhl matches 2 run dpbvfx fx charge ~ ~ ~ ~ ~ ~ 2eff9b 2 96
execute if score @s dke.edht matches 1 if score @s dke.edhl matches 3 run dpbvfx fx charge ~ ~ ~ ~ ~ ~ 2eff9b 1 96
function dke:edh/c_fx
execute if score @s dke.edht matches 96.. run function dke:edh/w_shot
