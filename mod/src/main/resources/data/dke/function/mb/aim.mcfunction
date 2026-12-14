# DPB mod 1.0.69: parte de METEOR BURST (Prime)
# Ultimate v89 METEOR BURST (Prime, antes a23 de Chaos Prison): apunta el bloque a un jugador al azar. Ejecutor: bloque lanzado. Forzar: /function dke:force/meteor_burst
tag @s add dke.mbfl
scoreboard players set @s dke.mb 0
# Ultimate v120: marca en el suelo donde va el meteorito (vfx/lng dke.lng.mk). Forzar: /function dke:force/meteor_burst
tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=random,limit=1] add dke.mb.tg
execute facing entity @a[tag=dke.mb.tg,limit=1] feet run tp @s ~ ~ ~ ~ ~
execute at @a[tag=dke.mb.tg,limit=1] positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.lng","dke.lng.mk"]}
tag @a remove dke.mb.tg
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.ender_dragon.shoot hostile @s ~ ~ ~ 1 0.6
