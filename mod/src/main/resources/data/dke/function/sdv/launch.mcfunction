# DPB mod 1.0.69: parte de SUPER DIVE (Prime)
# beacon NUEVO desde el punto del impacto, orientado (horizontal) hacia el jugador mas cercano. Ejecutor: global.
scoreboard players set $lf dke.sq 0
execute as @e[type=minecraft:marker,tag=dke.sdv.o,limit=1] at @s positioned over motion_blocking if entity @p[gamemode=!spectator,predicate=dke:dragon_lair] facing entity @p[gamemode=!spectator,predicate=dke:dragon_lair] feet rotated ~ 0 run function dke:sdv/go
execute if score $lf dke.sq matches 0 as @e[type=minecraft:marker,tag=dke.sdv.o,limit=1] at @s positioned over motion_blocking rotated ~ 0 run function dke:sdv/go
# DPB mod 1.0: SUPER DIVE: el aura del dragon se intensifica en la embestida / forzar: /function dke:force/super_dive
dpbvfx auraboost @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon] 30
