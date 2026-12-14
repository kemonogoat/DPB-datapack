# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.42: la rueda normal que explota contra una pared se parte en 2 (edh/split) / ejecutor: rueda dke.edh.w / forzar: /dpbhook chest eye cerca de una pared
# DPB mod 1.0.22: la rueda explota contra una pared de 3 o mas bloques: estallido del mod, polvo morado y 20 de dano (la mediana 14, la pequena 8) a los jugadores cerca; desaparece sin partirse / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
function dke:edh/split_fx
# DPB mod 1.0.34: explosion VFX de lineas (sin bolitas cuadradas de blastwave) / ejecutor: rueda / forzar: /dpbhook chest eye contra una pared
execute at @s run dpbvfx lines blast ~ ~ ~ 0.5 0 2EFF9B 20
execute at @s run playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 3 0.8
execute if score @s dke.edhl matches 1 at @s as @a[gamemode=!spectator,distance=..5] run function dke:edh/hit {d:20}
execute if score @s dke.edhl matches 2 at @s as @a[gamemode=!spectator,distance=..4] run function dke:edh/hit {d:14}
execute if score @s dke.edhl matches 3 at @s as @a[gamemode=!spectator,distance=..2.5] run function dke:edh/hit {d:8}
tag @a remove dke.edh.ph
execute unless entity @s[tag=dke.edh.f] at @s run function dke:edh/split
tag @s add dke.edh.x
