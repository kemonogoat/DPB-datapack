# Ultimate v198: a23: fija la inclinacion hacia los pies del jugador (entre 15 y 70 grados) y empieza 70 grados a un lado / ejecutor: dragon / forzar: /function dke:force/cp/a23
execute as @e[type=minecraft:marker,tag=dke.cpnlr,limit=1] at @s facing entity @p[gamemode=!spectator,predicate=dke:dragon_lair] feet run tp @s ~ ~ ~ ~ ~
execute store result score $lzy dke.f1 run data get entity @e[type=minecraft:marker,tag=dke.cpnlr,limit=1] Rotation[0] 10
execute store result score $lzp dke.f1 run data get entity @e[type=minecraft:marker,tag=dke.cpnlr,limit=1] Rotation[1] 10
scoreboard players add $lzy dke.f1 700
execute if score $lzp dke.f1 matches ..149 run scoreboard players set $lzp dke.f1 150
execute if score $lzp dke.f1 matches 701.. run scoreboard players set $lzp dke.f1 700
scoreboard players set #14 dke.f1 14
playsound minecraft:entity.evoker.prepare_summon hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 0.5
playsound minecraft:entity.enderman.stare hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 1.5
playsound minecraft:ambient.basalt_deltas.mood hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 0.8
playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 0.5
