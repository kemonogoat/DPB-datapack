# DPB mod 1.0.69: parte de GHASTMINE (Prime)
# un rayo por tick desde el ghast con su rotacion actual. DPB mod 1.0.8: el laser lo dibuja el mod en violeta (dslineto
# violetlaser) hasta donde acaba el raycast. Ejecutor: ghast. Forzar: /function dke:force/ghastmine
# DPB mod 1.0.17: cuenta los ticks que apunta fuera de la isla (dke.gmo) / ejecutor: ghast / forzar: /function dke:force/ghastmine
scoreboard players operation $o dke.gm = @s dke.gmo
scoreboard players set $n dke.gm 0
kill @e[type=minecraft:marker,tag=dke.gm.end]
execute positioned ~ ~1.5 ~ positioned ^ ^ ^3 run function dke:gm/ray
execute positioned ~ ~1.5 ~ positioned ^ ^ ^3 if entity @e[type=minecraft:marker,tag=dke.gm.end,limit=1] run dpbvfx dslineto ~ ~ ~ @n[type=minecraft:marker,tag=dke.gm.end] violetlaser 0.55 3
execute if entity @e[type=minecraft:marker,tag=dke.gm.hit,limit=1] run scoreboard players set @s dke.gmo 0
execute unless entity @e[type=minecraft:marker,tag=dke.gm.hit,limit=1] run scoreboard players add @s dke.gmo 1
kill @e[type=minecraft:marker,tag=dke.gm.end]
