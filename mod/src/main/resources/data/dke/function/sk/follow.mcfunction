# DPB mod 1.0.69: parte de SHOCKTRAIN (Prime)
# la marca sigue al jugador objetivo durante el 1.er segundo (si ya no esta, pasa a otro al azar)
execute unless entity @a[tag=dke.sk.t,gamemode=!spectator,limit=1] run tag @a remove dke.sk.t
execute unless entity @a[tag=dke.sk.t,gamemode=!spectator,limit=1] run tag @r[predicate=dke:dragon_lair,gamemode=!spectator] add dke.sk.t
execute as @a[tag=dke.sk.t,gamemode=!spectator,limit=1] at @s run tp @e[type=minecraft:marker,tag=dke.sk.m,limit=1] ~ ~1 ~
