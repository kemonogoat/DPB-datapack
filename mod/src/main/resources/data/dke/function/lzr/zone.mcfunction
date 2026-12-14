# DPB mod 1.0.69: parte de BLAST y FURIOUS BLAST (Prime)
# v72: crea la zona de ESTA ronda (suelo bajo el jugador mas cercano al dragon, fija toda la ronda). Si no hay jugador no crea nada.
tag @a remove dke.lzr.t
tag @p[gamemode=!spectator,predicate=dke:dragon_lair] add dke.lzr.t
kill @e[type=minecraft:marker,tag=dke.lzr.zone]
execute at @a[tag=dke.lzr.t,limit=1] positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.lzr.zone"]}
tag @a remove dke.lzr.t
