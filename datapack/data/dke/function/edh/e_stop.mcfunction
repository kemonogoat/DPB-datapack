# Ultimate v212: apunta tambien a jugadores en creativo (el dano sigue sin afectarles) / ejecutor: igual que abajo / forzar: /function dke:force/eye_dash
# Ultimate v211: EYE DASH: el ojo se detiene: sube al centro de la rueda (3.1 bloques) y se crea la rueda grande en formacion (estado 1) / ejecutor: ojo dke.edh.e / forzar: /function dke:force/eye_dash
execute if entity @s[tag=dke.edh.ef] run return 0
tag @s add dke.edh.ef
data merge entity @s {teleport_duration:20}
tp @s ~ ~3.1 ~
scoreboard players set $l dke.edh 1
scoreboard players set $st dke.edh 1
execute positioned ~ ~3.1 ~ facing entity @p[gamemode=!spectator] feet rotated ~ 0 run function dke:edh/mk
