# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.34: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v211: EYE DASH: dano de la rueda (player_attack, del dragon) / ejecutor: jugador / forzar: /function dke:force/eye_dash
tag @s add dke.edh.ph
# DPB mod 1.0.34: el dano sale de la rueda (at ~ ~ ~): el empujon va hacia fuera de la rueda y no hacia el dragon oculto / ejecutor: jugador (en la rueda) / forzar: /dpbhook chest eye
$damage @s $(d) minecraft:player_attack at ~ ~ ~
playsound minecraft:entity.player.attack.strong hostile @a[distance=..32] ~ ~ ~ 2 0.6
playsound minecraft:entity.player.attack.crit hostile @a[distance=..32] ~ ~ ~ 2 0.8
dpbvfx puff spark ~ ~1 ~ 0.4 0.5 0.4 0.4 25 1 FFF2B0
