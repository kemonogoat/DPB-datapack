# DPB mod 1.0.69: parte de FURIOUS DRILL (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF7A1A, blanco -> 00E5FF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v209 (dano por jugador con execute as, antes no cargaba): explosion falsa de creeper cargado en el taladro (30 de dano a <=3, 18 a <=5.5, 8 a <=8 bloques), sin romper bloques / ejecutor: marcador dke.sd.g (suelo del taladro) / forzar: /function dke:force/furious_drill
dpbvfx puff boom ~ ~1 ~ 1.5 0.5 1.5 0 4 2.5 FFB070
dpbvfx puff spark ~ ~1.5 ~ 2.5 1.5 2.5 0.4 80 1 A0E8FF
dpbvfx puff glow ~ ~1 ~ 3 1 3 0 80 2.5 [0.902,0.431,0.0902]
dpbvfx puff shard ~ ~0.5 ~ 2 0.5 2 0.4 100 1 3A1C06
playsound minecraft:entity.creeper.primed hostile @a[distance=..96] ~ ~ ~ 3 0.5
playsound minecraft:entity.generic.explode hostile @a[distance=..96] ~ ~ ~ 6 0.6
playsound minecraft:entity.lightning_bolt.thunder hostile @a[distance=..96] ~ ~ ~ 2 1.4
execute as @a[gamemode=!spectator,gamemode=!creative,distance=..3] run damage @s 30 minecraft:explosion
execute as @a[gamemode=!spectator,gamemode=!creative,distance=3.001..5.5] run damage @s 18 minecraft:explosion
execute as @a[gamemode=!spectator,gamemode=!creative,distance=5.501..8] run damage @s 8 minecraft:explosion
