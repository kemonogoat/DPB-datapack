# DPB mod 1.0.69: parte de CREEPER MARK (Chaos Prison)
tag @a remove dke.f1ds
tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1ds
kill @e[type=minecraft:marker,tag=dke.f1smk]
execute at @a[tag=dke.f1ds,limit=1] positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.f1smk"]}
execute as @a[tag=dke.f1ds] at @s run playsound minecraft:block.fire.extinguish hostile @s ~ ~ ~ 1.4 0.6
