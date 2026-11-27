# Ultimate v89 METEOR BURST (Prime, antes a23 de Chaos Prison): apunta el bloque a un jugador al azar. Ejecutor: bloque lanzado. Forzar: /function dke:force/meteor_burst
tag @s add dke.mbfl
scoreboard players set @s dke.mb 0
execute facing entity @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=random,limit=1] feet run tp @s ~ ~ ~ ~ ~
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.ender_dragon.shoot hostile @s ~ ~ ~ 1 0.6
