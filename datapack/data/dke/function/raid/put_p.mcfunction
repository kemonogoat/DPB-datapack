# macro: id, v, lx, dd. RESPALDO 2: junto a un jugador de la guarida (a 7-9 bloques)
$execute in minecraft:the_end as @a[predicate=dke:dragon_lair,gamemode=!spectator,sort=random,limit=1] at @s positioned ~$(lx) ~ ~$(dd) run function dke:raid/sk {id:"$(id)",v:"$(v)"}
