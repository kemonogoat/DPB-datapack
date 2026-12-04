# Ultimate v200: la carga apunta a un jugador al azar del nido y marca el suelo (dke.lng.mk, como METEOR BURST) / ejecutor: item_display dke.fdr.mc / forzar: /function dke:force/furious_drill
tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=random,limit=1] add dke.fdr.tg
execute facing entity @a[tag=dke.fdr.tg,limit=1] feet run tp @s ~ ~ ~ ~ ~
execute at @a[tag=dke.fdr.tg,limit=1] positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.lng","dke.lng.mk"]}
tag @a remove dke.fdr.tg
playsound minecraft:entity.ghast.shoot hostile @a[distance=..96] ~ ~ ~ 2 0.6
