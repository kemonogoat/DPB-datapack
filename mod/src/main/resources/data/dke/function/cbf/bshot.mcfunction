# Ultimate v220: fireshot grande: la vara gigante sale disparada hacia el punto bloqueado (o al jugador mas cercano) / ejecutor: global / forzar: /function dke:force/chimera_fire
execute if entity @e[type=minecraft:marker,tag=dke.cb.lk,limit=1] as @e[type=minecraft:item_display,tag=dke.cbf.or,limit=1] at @s facing entity @e[type=minecraft:marker,tag=dke.cb.lk,limit=1] feet run function dke:cbf/b_go
execute unless entity @e[type=minecraft:marker,tag=dke.cb.lk,limit=1] as @e[type=minecraft:item_display,tag=dke.cbf.or,limit=1] at @s facing entity @p[gamemode=!spectator] eyes run function dke:cbf/b_go
kill @e[type=minecraft:marker,tag=dke.cb.lk]
