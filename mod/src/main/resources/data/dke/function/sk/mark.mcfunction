# DPB mod 1.0.69: parte de SHOCKTRAIN (Prime)
# marca la posicion actual (pecho) del jugador objetivo (dke.sk.t). Si ya no esta, elige otro. Global.
kill @e[type=minecraft:marker,tag=dke.sk.m]
execute as @a[tag=dke.sk.t,gamemode=!spectator,limit=1] at @s positioned ~ ~1 ~ run summon minecraft:marker ~ ~ ~ {Tags:["dke.sk.m"]}
execute unless entity @e[type=minecraft:marker,tag=dke.sk.m,limit=1] run tag @a remove dke.sk.t
execute unless entity @e[type=minecraft:marker,tag=dke.sk.m,limit=1] run tag @r[predicate=dke:dragon_lair,gamemode=!spectator] add dke.sk.t
execute unless entity @e[type=minecraft:marker,tag=dke.sk.m,limit=1] as @a[tag=dke.sk.t,gamemode=!spectator,limit=1] at @s positioned ~ ~1 ~ run summon minecraft:marker ~ ~ ~ {Tags:["dke.sk.m"]}
execute at @e[type=minecraft:marker,tag=dke.sk.m,limit=1] run playsound minecraft:entity.warden.sonic_charge hostile @a[distance=..96] ~ ~ ~ 2.5 1
