# ejecutor: cristal. Una flecha del arco hacia el jugador marcado (si ya no esta, el mas cercano)
execute unless entity @a[tag=dke.f1xt,gamemode=!spectator] run tag @p[gamemode=!spectator,predicate=dke:dragon_lair] add dke.f1xt
execute as @e[type=minecraft:item_display,tag=dke.f1tb,limit=1] at @s if entity @a[tag=dke.f1xt] facing entity @a[tag=dke.f1xt,limit=1] eyes run function dke:f1/tb_arrow
