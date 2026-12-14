# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# Ultimate v214: el ojo forma la rueda de su nivel (dke.edhl: centro a 3.1 / 2.33 / 0.78 del suelo) y queda enlazado a ella por dke.edhi / ejecutor: ojo dke.edh.e / forzar: /function dke:force/eye_dash
# Ultimate v212: apunta tambien a jugadores en creativo (el dano sigue sin afectarles) / ejecutor: igual que abajo / forzar: /function dke:force/eye_dash
# Ultimate v211: EYE DASH: el ojo se detiene: sube al centro de la rueda (3.1 bloques) y se crea la rueda grande en formacion (estado 1) / ejecutor: ojo dke.edh.e / forzar: /function dke:force/eye_dash
execute if entity @s[tag=dke.edh.ef] run return 0
tag @s add dke.edh.ef
data merge entity @s {teleport_duration:20}
scoreboard players operation $l dke.edh = @s dke.edhl
scoreboard players set $st dke.edh 1
execute if score $l dke.edh matches 1 run tp @s ~ ~3.1 ~
execute if score $l dke.edh matches 2 run tp @s ~ ~2.33 ~
execute if score $l dke.edh matches 3 run tp @s ~ ~0.78 ~
execute if score $l dke.edh matches 1 positioned ~ ~3.1 ~ facing entity @p[gamemode=!spectator] feet rotated ~ 0 run function dke:edh/mk
execute if score $l dke.edh matches 2 positioned ~ ~2.33 ~ facing entity @p[gamemode=!spectator] feet rotated ~ 0 run function dke:edh/mk
execute if score $l dke.edh matches 3 positioned ~ ~0.78 ~ facing entity @p[gamemode=!spectator] feet rotated ~ 0 run function dke:edh/mk
scoreboard players operation @s dke.edhi = $id dke.edh
