# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.34: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v216: FURIOUS EYE DASH: mismo dano que el disparo de fuego (cr/hit_ray): 20 + ceguera 0.5 s + veneno I 2 s; espera de 1 s (dke.edhc 20) / ejecutor: jugador alcanzado / forzar: /function dke:force/furious_eye_dash
scoreboard players set @s dke.edhc 20
damage @s 20 minecraft:player_attack
effect give @s minecraft:blindness 1 0 true
effect give @s minecraft:poison 2 0 true
playsound minecraft:entity.generic.extinguish_fire hostile @a[distance=..48] ~ ~1 ~ 1 1
dpbvfx puff flame ~ ~1 ~ 0.3 0.5 0.3 0.05 20 1 FF8A2A
