# DPB mod 1.0.69: parte de DEATHSTRIKE (Prime)
# DPB mod 1.0.17: DEATHSTRIKE: rutas simetricas al azar que hace el mod (dpb.ai.dragon.DeathRoutes), nunca cerca de las torres: barrido a 2,2 bloques por tick (antes 2,6-3,3); la pasada acaba al completar la ruta (4-7 s). El mod mueve las cabezas, dibuja los haces y borra la marca recorrida / ejecutor: global / forzar: /function dke:force/deathstrike
scoreboard players add $pf dke.ds 1
execute if score $act dke.vrt matches 0 as @e[type=minecraft:ender_dragon,tag=dke.ds.mark,limit=1] at @s run function dke:ds/vsel
execute at @n[type=minecraft:marker,tag=dke.ds.top] positioned ~ ~-1 ~ run dpbhook deathstrike step
execute as @e[type=minecraft:marker,tag=dke.ds.hd,tag=!dke.ds.done] at @s run function dke:ds/impact
execute if score $m dke.ds matches 0 as @e[type=minecraft:marker,tag=dke.ds.hd,tag=!dke.ds.done] at @s run function dke:ds/lz_sfx
# los 2 lasers se cruzan: escopeta de sonic booms (espera $mt)
execute if score $mt dke.ds matches 1.. run scoreboard players remove $mt dke.ds 1
execute if score $mt dke.ds matches 0 at @e[type=minecraft:marker,tag=dke.ds.ha,tag=!dke.ds.done,limit=1] if entity @e[type=minecraft:marker,tag=dke.ds.hb,tag=!dke.ds.done,distance=..5,limit=1] run function dke:ds/meet
execute unless entity @e[type=minecraft:marker,tag=dke.ds.hd,tag=!dke.ds.done,limit=1] run function dke:ds/round_end
