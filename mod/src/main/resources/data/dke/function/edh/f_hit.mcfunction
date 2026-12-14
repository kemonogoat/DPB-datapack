# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.34: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.33: colores complementarios (morado -> 2EFF9B, blanco -> FF2E92; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.16: tras el tercer golpe (volcan, edh/f_hit3) la rueda sigue corriendo / ejecutor: rueda dke.edh.f / forzar: /function dke:force/furious_eye_dash
# Ultimate v216: FURIOUS EYE DASH: choque de la rueda furiosa: 1o explosion de creeper, 2o de creeper cargado (frena, salta 10 bloques, rebota y vuelve a cargar: edh/f_air); 3o mini volcan con 3 cargas magicas (edh/v_new) y se rompe / ejecutor: rueda dke.edh.w (dke.edh.f) / forzar: /function dke:force/furious_eye_dash
execute if entity @s[tag=dke.edh.h3] run return 0
execute if entity @s[tag=dke.edh.h2] run return run function dke:edh/f_hit3
# DPB mod 1.0.20: sin creepers (danaban a los mobs de la raid): explosion del mod y dano solo a jugadores (16 en 4 bloques; la cargada 26 en 5,5) / ejecutor: rueda dke.edh.f / forzar: /function dke:force/furious_eye_dash
# DPB mod 1.0.34: explosiones VFX de lineas (sin bolitas cuadradas de blastwave) / ejecutor: rueda dke.edh.f / forzar: /dpbhook chest feye
execute if entity @s[tag=dke.edh.h1] run dpbvfx lines blast ~ ~-2.6 ~ 0.55 0 FF6A1A 20
execute unless entity @s[tag=dke.edh.h1] run dpbvfx lines blast ~ ~-2.6 ~ 0.4 0 FF6A1A 18
execute positioned ~ ~-2.6 ~ run playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 3 0.9
execute if entity @s[tag=dke.edh.h1] positioned ~ ~-2.6 ~ as @a[gamemode=!spectator,distance=..5.5] run function dke:edh/hit {d:26}
execute unless entity @s[tag=dke.edh.h1] positioned ~ ~-2.6 ~ as @a[gamemode=!spectator,distance=..4] run function dke:edh/hit {d:16}
execute if entity @s[tag=dke.edh.h1] run tag @s add dke.edh.h2
tag @s add dke.edh.h1
scoreboard players set @s dke.edh 6
scoreboard players set @s dke.edht 0
scoreboard players set @s dke.fmx 0
scoreboard players set @s dke.fmz 0
scoreboard players set @s dke.fmvy 127
execute store result score @s dke.fmy run dpbhook dget y 100
playsound minecraft:item.mace.smash_ground_heavy hostile @a[distance=..64] ~ ~ ~ 1.5 0.7
dpbvfx puff glow ~ ~ ~ 1.5 1.5 1.5 0.3 60 1.2 [0.18,1.0,0.608]
